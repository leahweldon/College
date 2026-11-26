<sub>[← CSU23021 · Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

# Lab 08 – Cache Memory

## Q1) Briefly describe why software developers should care about caches.

One of the main reasons that software developers should be caring about caches is because they have a significant impact on performance of the softwares. Basically caching is based on hierarchical storage of data and caching is the act of keeping data in storage to allow retrieval without having to request the data from the original source if that data will not change frequently.

Caches are used to store frequency access data or instructions in a fast low-latency memory that is closer to the processor than the main memory. If a software engineer accesses data that is already in the cache, they can receive it much faster than if they had received it from the main memory. This is very good for them because it would lead to significant performance improvements especially in applications that require frequent data access such as high performance computing or some databases they might be accessing.

Software engineering should know the importance of caching because it can increase the speed of a website without actually sacrificing anything in the process if done correctly. It is also important that they understand the challenges they may face when using caching because it is not as easy as it seems. They should know if they ever encounter caches that they need to ensure they are being used effectively because if not they can introduce performance issues and if a program has poor cache locality it can reduce its effectiveness.

Overall software engineers and developers should care about caches because they should be aware of how their code interacts with them and know how to take steps to optimise cache usage as it can benefit them greatly.

## Q2) Briefly describe the difference between a write-through and a write-back cache.

Firstly, a cache is a small fast memory that stores frequently used data to reduce the time it takes to access that data from the main memory.

Both the write-back cache and the right through cache are two different strategies for handling updates to the data in the cache. During a read operation, when the CPU determines a word in the cache, the main memory is not included in this transfer and therefore there are two ways that the system can proceed when the operation is a write.

The write-through cache immediately writes any changes made to the cache to both the cache and main memory to ensure the data in both are in sync. It is the simplest method to update the main memory with every memory write operation. This method however can have a slower write performance as a result of the write operations being done twice.

Then we have the write-back cache which only writes changes to the cache and defers writing the changes to the main memory until absolutely necessary. Essentially during the write operation only the cache location is updated. This location is marked by a flag so that it can later be revisited and copied to the main memory. This method has a faster write performance since changes can be compiled together and written to the main memory less frequently, but this can introduce the possibility of data inconsistencies between the main memory and the cache.

Overall when it comes to choosing between the write-back caching or the write-through caching, it depends on the specific requirements of the system that you are working on.

## Q3) Describe and contrast the differences between Fully-Associative / Direct-Mapped and N-Way Set-Associative cache organisations.

The way that cache memory is organised and how it maps data from the main memory is called cache organisation and there are three common cache organisations: Fully-Associative, Direct-Mapped, and N-Way Set-Associative.

For Direct-Mapping, each block from main memory has only one possible place in the cache organisation in this technique. This is done by dividing the cache into a set of fixed size blocks, and then each of those blocks are associated with a particular part of the main memory. One of the main disadvantages from using Direct mapping is that if there are multiple memory blocks mapped to the same cache block then this will cause cache conflicts and cache misses.

For Fully-Associative cache the mapping of the main memory block can be done with any of the cache blocks. It does not have any fixed mapping of the memory to the cache. This is one of the most expensive cache organisations because it does require a lot of hardware to compare all the tags to the cache blocks to find the correct one but overall it has the maximum flexibility of the organisations.

Finally we have the N-Way Set-Associative cache, which is a hybrid between the Direct-Mapped and Fully-Associative caches. The way that this organisation works is that it divides the cache into a set of small blocks and each set contains N cache blocks. This organisation has some flexibility because each of the memory blocks are mapped to a specific set, and can be mapped to any cache block within that set reducing the cost and the possibility of cache conflicts.

The differences between these three organisations can impact the performance of the cache.

## Q4) Caches are an important and scarce resource – describe how they are managed for maximum benefit.

Caches are an extremely important resource but they are also a scarce resource which means that there is a limited amount of data that can be stored in the cache, but they're very useful for improving a systems performance.

When one uses caches, it is important to have effective cache management to ensure the cache is being used to its maximum potential and giving the greatest benefit to your system.

One of the most effective ways of doing this is to prioritise data that is stored in the cache. You need to identify any other data that is likely to be accessed in the future or likely to be accessed multiple times and have that stored in the cache while any of the less frequently used data can be removed from the cache to make room for new data called cache eviction.

By removing the data that is the least frequently used and the least recently used you are managing caches so that they can have the maximum benefit to your system.

Another important aspect of managing caches is to make sure that all the copies of the same data across different caches are kept up to date to prevent cache conflicts and cache misses.

Another way for effective cache management is to manage the size of the cache. The size of the cache is typically limited by the amount of memory available in the system and usually a larger cache size will have a better performance as it allows more data to be stored in the cache reducing the frequency of cache misses. The larger the cache size, the more memory that is required and it also increases the access time and takes longer.

In this case, for the caches to be managed for maximum benefit the software engineer will have to find the optimal cache size for the given system which has to factor in the size of the data sets, the workload, and memory that is available.

Overall there are many different ways that the caches are managed to ensure that you obtain their maximum benefit.

## Q5) ARM Assembly Loop and Cache Performance

Using the same example configuration that is given in W09L01, write a short for-loop in ARM assembly (that is different from the example given in the lecture notes) and illustrate how long it might take to execute the code:

- In the presence of an initially cold cache (no instructions/data are cached)
- In the presence of an initially warm cache (all instructions/data are cached)
- With the cache entirely disabled

### ARM Assembly

```asm
// Initialize variables
Mov r0, #10            // Set the loop counter to 10
Mov r1, #0             // Initialize the sum to 0

// Loop over the numbers
L1:
    Add r1, r1, r0     // Add the current number to the sum
    Subs r0, r0, #1    // Decrement the loop counter
    Bne L1             // Loop until the counter is zero
```

### Initially Cold Cache

10 + 10 + 1 + 1 + 1 = 23 ns per iteration of the loop.

Code executes 10 times:

**10 × 23 = 230 ns**

### Initially Warm Cache

1 + 1 + 1 + 1 + 1 = 5 ns per iteration of the loop.

Code executes 10 times:

**10 × 5 = 50 ns**

### Cache Entirely Disabled

10 + 10 + 10 + 10 + 10 = 50 ns per iteration of the loop.

Code executes 10 times:

**10 × 50 = 500 ns**

---

<sub>[← Back to Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>
