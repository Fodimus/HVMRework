using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;

namespace GreenT.Modules.Configs
{
    static public class ExtensionMethods
    {
        static public Random random = new Random();
        static public T Random<T>(this IEnumerable<T> list)
        {
            return list.ElementAt(random.Next(list.Count()));
        }
        static public T Random<T>(this T[] array)
        {
            return array[random.Next(array.Length)];
        }
        static public IEnumerable<T> Random<T>(this IEnumerable<T> collection, int countOfRandomElements)
        {
            var array = collection.ToArray();
            var collectionSize = array.Length;
            for (int id = 0; id < countOfRandomElements; id++)
                yield return array[random.Next(collectionSize)];
        }

        public static IEnumerable<T> AsEnumerable<T>(this T item)
        {
            yield return item;
        }
        static public T Multiply<T, K>(T a, K b) where K : struct, IComparable, IComparable<K>, IEquatable<K>
            => GenericArithmetic<T, K>.Multiply(a, b);
        static public K Add<K>(K a, K b) => GenericArithmetic<K, K>.Add(a, b);
        static public K Substract<K>(K a, K b) => GenericArithmetic<K, K>.Subtract(a, b);

        static public double Clamp(double value, double min, double max)
        {
            var current = Math.Max(value, min);
            return Math.Min(current, max);
        }
        public static string FirstCharToUpper(this string input)
        {
            switch (input)
            {
                case null: throw new ArgumentNullException(nameof(input));
                case "": throw new ArgumentException($"{nameof(input)} cannot be empty", nameof(input));
                default: return input.First().ToString().ToUpper() + input.Substring(1);
            }
        }

        public static string PathCombineUnixStyle(params string[] path)
        {
            return Path.Combine(path).Replace('\\', '/');
        }

    }

    public class GenericArithmetic<T, K>
    {
        static Func<T, K, T> Multiplication;
        static Func<T, T, T> Addition;
        static Func<T, T, T> Subtraction;

        static GenericArithmetic()
        {
            GenericArithmetic<sbyte, sbyte>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, short>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, int>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, long>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, byte>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, ushort>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, uint>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, ulong>.Multiplication = (a, b) => (sbyte)(a * (sbyte)b);
            GenericArithmetic<sbyte, decimal>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, float>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<sbyte, double>.Multiplication = (a, b) => (sbyte)(a * b);
            GenericArithmetic<short, sbyte>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, short>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, int>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, long>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, byte>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, ushort>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, uint>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, ulong>.Multiplication = (a, b) => (short)(a * (short)b);
            GenericArithmetic<short, decimal>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, float>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<short, double>.Multiplication = (a, b) => (short)(a * b);
            GenericArithmetic<int, sbyte>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, short>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, int>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, long>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, byte>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, ushort>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, uint>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, ulong>.Multiplication = (a, b) => (a * (int)b);
            GenericArithmetic<int, decimal>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, float>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<int, double>.Multiplication = (a, b) => (int)(a * b);
            GenericArithmetic<long, sbyte>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, short>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, int>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, long>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, byte>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, ushort>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, uint>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, ulong>.Multiplication = (a, b) => (a * (long)b);
            GenericArithmetic<long, decimal>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, float>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<long, double>.Multiplication = (a, b) => (long)(a * b);
            GenericArithmetic<byte, sbyte>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, short>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, int>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, long>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, byte>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, ushort>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, uint>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, ulong>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, decimal>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, float>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<byte, double>.Multiplication = (a, b) => (byte)(a * b);
            GenericArithmetic<ushort, sbyte>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, short>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, int>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, long>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, byte>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, ushort>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, uint>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, ulong>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, decimal>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, float>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<ushort, double>.Multiplication = (a, b) => (ushort)(a * b);
            GenericArithmetic<uint, sbyte>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, short>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, int>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, long>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, byte>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, ushort>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, uint>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, ulong>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, decimal>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, float>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<uint, double>.Multiplication = (a, b) => (uint)(a * b);
            GenericArithmetic<ulong, sbyte>.Multiplication = (a, b) => (a * (ulong)b);
            GenericArithmetic<ulong, short>.Multiplication = (a, b) => (a * (ulong)b);
            GenericArithmetic<ulong, int>.Multiplication = (a, b) => a * (ulong)b;
            GenericArithmetic<ulong, long>.Multiplication = (a, b) => a * (ulong)b;
            GenericArithmetic<ulong, byte>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<ulong, ushort>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<ulong, uint>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<ulong, ulong>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<ulong, decimal>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<ulong, float>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<ulong, double>.Multiplication = (a, b) => (ulong)(a * b);
            GenericArithmetic<decimal, sbyte>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, short>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, int>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, long>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, byte>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, ushort>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, uint>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, ulong>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, decimal>.Multiplication = (a, b) => (decimal)(a * b);
            GenericArithmetic<decimal, float>.Multiplication = (a, b) => (a * (decimal)b);
            GenericArithmetic<decimal, double>.Multiplication = (a, b) => (a * (decimal)b);
            GenericArithmetic<float, sbyte>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, short>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, int>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, long>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, byte>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, ushort>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, uint>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, ulong>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, decimal>.Multiplication = (a, b) => (a * (float)b);
            GenericArithmetic<float, float>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<float, double>.Multiplication = (a, b) => (float)(a * b);
            GenericArithmetic<double, sbyte>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, short>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, int>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, long>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, byte>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, ushort>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, uint>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, ulong>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, decimal>.Multiplication = (a, b) => (a * (double)b);
            GenericArithmetic<double, float>.Multiplication = (a, b) => (double)(a * b);
            GenericArithmetic<double, double>.Multiplication = (a, b) => (double)(a * b);

            GenericArithmetic<sbyte, sbyte>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, short>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, int>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, long>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, byte>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, ushort>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, uint>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, ulong>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, decimal>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, float>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<sbyte, double>.Addition = (a, b) => (sbyte)(a + b);
            GenericArithmetic<short, sbyte>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, short>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, int>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, long>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, byte>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, ushort>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, uint>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, ulong>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, decimal>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, float>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<short, double>.Addition = (a, b) => (short)(a + b);
            GenericArithmetic<int, sbyte>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, short>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, int>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, long>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, byte>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, ushort>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, uint>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, ulong>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, decimal>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, float>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<int, double>.Addition = (a, b) => (int)(a + b);
            GenericArithmetic<long, sbyte>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, short>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, int>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, long>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, byte>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, ushort>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, uint>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, ulong>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, decimal>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, float>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<long, double>.Addition = (a, b) => (long)(a + b);
            GenericArithmetic<byte, sbyte>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, short>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, int>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, long>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, byte>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, ushort>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, uint>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, ulong>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, decimal>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, float>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<byte, double>.Addition = (a, b) => (byte)(a + b);
            GenericArithmetic<ushort, sbyte>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, short>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, int>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, long>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, byte>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, ushort>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, uint>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, ulong>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, decimal>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, float>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<ushort, double>.Addition = (a, b) => (ushort)(a + b);
            GenericArithmetic<uint, sbyte>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, short>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, int>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, long>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, byte>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, ushort>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, uint>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, ulong>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, decimal>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, float>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<uint, double>.Addition = (a, b) => (uint)(a + b);
            GenericArithmetic<ulong, sbyte>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, short>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, int>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, long>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, byte>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, ushort>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, uint>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, ulong>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, decimal>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, float>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<ulong, double>.Addition = (a, b) => (ulong)(a + b);
            GenericArithmetic<decimal, sbyte>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, short>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, int>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, long>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, byte>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, ushort>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, uint>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, ulong>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, decimal>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, float>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<decimal, double>.Addition = (a, b) => (decimal)(a + b);
            GenericArithmetic<float, sbyte>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, short>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, int>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, long>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, byte>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, ushort>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, uint>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, ulong>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, decimal>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, float>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<float, double>.Addition = (a, b) => (float)(a + b);
            GenericArithmetic<double, sbyte>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, short>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, int>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, long>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, byte>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, ushort>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, uint>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, ulong>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, decimal>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, float>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<double, double>.Addition = (a, b) => (double)(a + b);
            GenericArithmetic<string, string>.Addition = (a, b) => a + b;

            GenericArithmetic<sbyte, sbyte>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, short>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, int>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, long>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, byte>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, ushort>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, uint>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, ulong>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, decimal>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, float>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<sbyte, double>.Subtraction = (a, b) => (sbyte)(a - b);
            GenericArithmetic<short, sbyte>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, short>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, int>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, long>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, byte>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, ushort>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, uint>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, ulong>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, decimal>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, float>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<short, double>.Subtraction = (a, b) => (short)(a - b);
            GenericArithmetic<int, sbyte>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, short>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, int>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, long>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, byte>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, ushort>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, uint>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, ulong>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, decimal>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, float>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<int, double>.Subtraction = (a, b) => (int)(a - b);
            GenericArithmetic<long, sbyte>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, short>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, int>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, long>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, byte>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, ushort>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, uint>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, ulong>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, decimal>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, float>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<long, double>.Subtraction = (a, b) => (long)(a - b);
            GenericArithmetic<byte, sbyte>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, short>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, int>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, long>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, byte>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, ushort>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, uint>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, ulong>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, decimal>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, float>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<byte, double>.Subtraction = (a, b) => (byte)(a - b);
            GenericArithmetic<ushort, sbyte>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, short>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, int>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, long>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, byte>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, ushort>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, uint>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, ulong>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, decimal>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, float>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<ushort, double>.Subtraction = (a, b) => (ushort)(a - b);
            GenericArithmetic<uint, sbyte>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, short>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, int>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, long>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, byte>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, ushort>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, uint>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, ulong>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, decimal>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, float>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<uint, double>.Subtraction = (a, b) => (uint)(a - b);
            GenericArithmetic<ulong, sbyte>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, short>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, int>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, long>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, byte>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, ushort>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, uint>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, ulong>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, decimal>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, float>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<ulong, double>.Subtraction = (a, b) => (ulong)(a - b);
            GenericArithmetic<decimal, sbyte>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, short>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, int>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, long>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, byte>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, ushort>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, uint>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, ulong>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, decimal>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, float>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<decimal, double>.Subtraction = (a, b) => (decimal)(a - b);
            GenericArithmetic<float, sbyte>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, short>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, int>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, long>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, byte>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, ushort>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, uint>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, ulong>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, decimal>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, float>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<float, double>.Subtraction = (a, b) => (float)(a - b);
            GenericArithmetic<double, sbyte>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, short>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, int>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, long>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, byte>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, ushort>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, uint>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, ulong>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, decimal>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, float>.Subtraction = (a, b) => (double)(a - b);
            GenericArithmetic<double, double>.Subtraction = (a, b) => (double)(a - b);
        }

        public static T Add(T t1, T t2)
        {
            return Addition(t1, t2);
        }

        public static T Subtract(T t1, T t2)
        {
            return Subtraction(t1, t2);
        }

        public static T Multiply(T t1, K t2)
        {
            return Multiplication(t1, t2);
        }
    }
}