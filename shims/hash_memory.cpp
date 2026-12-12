/*
 * SPDX-FileCopyrightText: 2026 The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#include <cstddef>
#include <functional>

namespace std {
inline namespace __1 {

__attribute__((visibility("default"))) size_t __hash_memory(const void* ptr, size_t len) noexcept {
    return __murmur2_or_cityhash<size_t>()(ptr, len);
}

}  // namespace __1
}  // namespace std
