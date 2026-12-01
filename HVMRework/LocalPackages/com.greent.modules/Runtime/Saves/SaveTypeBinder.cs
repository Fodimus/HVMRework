using System;
using System.Collections.Generic;
using System.Reflection;
using System.Runtime.Serialization;

namespace GreenT.Modules.Saves
{
    // Resolves only the supplied DTO field graph. Never loads types named by a save file.
    public sealed class SaveTypeBinder : SerializationBinder
    {
        readonly Dictionary<string, Type> types = new Dictionary<string, Type>();

        public SaveTypeBinder(params Type[] roots)
        {
            foreach (Type root in roots) Add(root);
        }

        void Add(Type type)
        {
            string key = type.Assembly.FullName + "|" + type.FullName;
            if (types.ContainsKey(key)) return;
            if (!type.IsSerializable) throw new SerializationException("Save type is not serializable: " + type.FullName);
            types.Add(key, type);
            if (type.IsArray) { Add(type.GetElementType()); return; }
            if (type.IsPrimitive || type.IsEnum || type == typeof(string)) return;
            for (Type current = type; current != null && current != typeof(object); current = current.BaseType)
                foreach (FieldInfo field in current.GetFields(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.DeclaredOnly))
                    if (!field.IsNotSerialized) Add(field.FieldType);
        }

        public override Type BindToType(string assemblyName, string typeName)
        {
            if (types.TryGetValue(assemblyName + "|" + typeName, out Type type)) return type;
            throw new SerializationException("Unexpected type in binary profile: " + typeName);
        }
    }
}
