mergeInto(LibraryManager.library, {
  $GreenTBinaryStorage__deps: ['$stringToNewUTF8', 'malloc', 'free'],
  $GreenTBinaryStorage: {
    execute: function(key, bytes, context, callback) {
      var finished = false, db = null, transaction = null, failure = null;
      function finish(status, value) {
        if (finished) return;
        finished = true;
        if (db) db.close();
        var pointer = 0, length = 0;
        if (value instanceof Uint8Array) {
          length = value.length;
          pointer = _malloc(length || 1);
          HEAPU8.set(value, pointer);
        } else if (typeof value === 'string') pointer = stringToNewUTF8(value);
        try { {{{ makeDynCall('viiii', 'callback') }}}(context, status, pointer, length); }
        finally { if (pointer) _free(pointer); }
      }
      function errorText(error) {
        return error ? error.name + ': ' + error.message : 'IndexedDB transaction aborted.';
      }
      try {
        var open = indexedDB.open('greent.binary.saves', 1);
        open.onupgradeneeded = function() { open.result.createObjectStore('profiles'); };
        open.onerror = function() { finish(2, errorText(open.error)); };
        open.onblocked = function() { finish(2, 'Close other game tabs and retry opening storage.'); };
        open.onsuccess = function() {
          db = open.result;
          if (finished) { db.close(); return; }
          db.onversionchange = function() { db.close(); };
          try {
            transaction = db.transaction('profiles', bytes === null ? 'readonly' : 'readwrite', { durability: 'strict' });
            var value;
            transaction.oncomplete = function() {
              if (bytes !== null) finish(0, null);
              else if (value === undefined) finish(1, null);
              else if (!(value instanceof Uint8Array)) finish(3, 'The stored profile is not binary data.');
              else finish(0, value);
            };
            transaction.onabort = function() { finish(2, errorText(failure || transaction.error)); };
            var store = transaction.objectStore('profiles');
            var request = bytes === null ? store.get(key) : store.put(bytes, key);
            request.onsuccess = function() { value = request.result; };
            request.onerror = function() { failure = request.error; };
          } catch (error) {
            if (transaction) { failure = error; transaction.abort(); }
            else finish(2, errorText(error));
          }
        };
      } catch (error) { finish(2, errorText(error)); }
    }
  },
  GreenT_BinaryRead__deps: ['$GreenTBinaryStorage', '$UTF8ToString'],
  GreenT_BinaryRead: function(key, context, callback) {
    GreenTBinaryStorage.execute(UTF8ToString(key), null, context, callback);
  },
  GreenT_BinaryWrite__deps: ['$GreenTBinaryStorage', '$UTF8ToString'],
  GreenT_BinaryWrite: function(key, bytes, length, context, callback) {
    GreenTBinaryStorage.execute(UTF8ToString(key), HEAPU8.slice(bytes, bytes + length), context, callback);
  }
});
