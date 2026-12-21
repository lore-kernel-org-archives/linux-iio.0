Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873858;
	b=avmgZbYtDb/pOCQk9rf5HMC9Lr9zUIudJS8n+ktlFjmBRSMC2f5NizcIZwHV9hGWSyoL
	 m2AcleKQET+z1ZOqClyLse4dDfnFQ/uZXNgrPaNiM/EtBNS2lYwfEUTo6Mmwx1ghzT9ku
	 46ShLDol89Pw9m9DRM1+uf6S15H6I6X0TKNchAI8D8DPvkkqzxnKbVD/+GOCM8kL1euRa
	 rWXC6EWK/G9ZE9NKkpM78JM+R/mAItyiKenqmZmz7gihL8Br88wFc5nVOMw9vYYjigTDk
	 FZPcfLBDWBh1X8y64+nEWK+voxOYAoQZNiZg7BLwGGzNBXg2FOY1rksZkGI9WbR5eyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nIum37ZG7wvZGYpWij1a3Eui9aVCkHDTXqX4WakenH8=;
	b=fYatUV0NQ7BpK4kKEvUhWicHfU5W2VesMt/2YzbJs/GAeO0jhrMrpCbNJ1P20EWEwO/q
	 7v41263Y4KSSoOFyJSs4fi9aNQggP+DbXUDS+6QQcPUtxcCz7Jix+p7Jv+ZHM6nVh/d/v
	 bvqsNj6yMbmkEiw3ieT7GrBtCDTI5OLEjN08dIvHqhAvQDFOMdkn/1J6w8qFdKZke1c+J
	 hJfiKVkz+EpOG0IAIghlayFjrMV1q8wXFtb+yQAZN6vhEaL8AMl/02rtQdZdPP6VdYlaW
	 Hx7PkltucXXu1guz4K6YXI9vYR3dIQh7Wbd9GWSoFztvbbLV4RoiNMOqKQPAGX4T4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o73lj8oC;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DA96085E11
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 17:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DA96085E11
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o73lj8oC
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso3563780a12.2
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873857; x=1798478657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIum37ZG7wvZGYpWij1a3Eui9aVCkHDTXqX4WakenH8=;
        b=o73lj8oCtAK18ogDcvyr1R+k2PKhZpEanMrJGGieIpkAIjLRSSirwlJ6rAzA7tSuvG
         vO0RODdAtCaIA894mozxA2cQ/5WrSDpdkPtipxww9hZkObS1IhiSvZ6RCOuM0MVBsQJW
         22gXjpCZDYhwAbSUbRtgt6CqtYsV3SAY082LBlDM17G1Gkfe5vJay8mJ3v7XcOPFP2UM
         eKNyHkW0VCECpmqSuTcxnk2XDwsAGU83yu+STPdQt/5At3YZpp61KCqzx59TPShrwVVi
         bai99K3FHGQs81+5wrF+NcknhKjTu/vx6mPnWbv72Q5iqd1dEiqbTVZhFKyXPCcwSdxB
         nIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873857; x=1798478657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nIum37ZG7wvZGYpWij1a3Eui9aVCkHDTXqX4WakenH8=;
        b=YPLAgvA6MjDea4fbjnLAgB5WFWNW/OPAC8ve1WF0COBV21S0BDUTuCoI04F3XETWql
         J8R/11dTrDKuW6aJ9wrIrvU3HN0TBz+waC/i76DrRPfVD60KW6mtuxz/0t8I9u4StnZC
         OEgmoHF4j1AWWp/rxgUr7IGQfVO3xX/pLr+U+bwSO/Hu9Yzo7vrzoAkgScUWOjJW8ffr
         OoqkA1pjyumagxveGPz+ivBmGc33orMM1Lre06OhFevtNggNNMn/RceZ3ep7AcELbZEN
         Zgt7uoMuquz8/Ff7TmriCZlknFFdIaNGIjJP2S9vBmh3ajWiZnsHsIKfdqDclkPWFfZI
         1mwQ==
X-Forwarded-Encrypted: i=1; AL+hErFqf/D29YDr/7sdCThVYBrbOBrtUz05lbuiRqtpUhl7zZ2ZqMgYAjRDtHJR6HEofRJdiFfmk+2+XYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxqRuaSiFQSXD/B36jZEEfZ+u4YzRDOoQI/FzNklxnzXeMWeKR
	R9zwcLH7tsOTRedcpJmkDlJy6aUOAwhdIqaiYohAjnDT7eE0G0QSxe6Q
X-Gm-Gg: AZFdTZe2vLQY/CNViv7i2jcTHyFv9rhW9Uc5eE4z1Z2LIWOh4p7aPfpq8OI7YOMx4tH
	UYOcqPIQcYogE/HrvY93B78zlhpzoDDMWXyi+wJamAaYXjLUs4JbrBQlF9Z1XQdHcY79cH7tD3W
	cTo5o1T/NjQAUlfuIcv/AWEUZKzKVAZPWjQL47xiIbtPqXRc6i4hlr+tVR3aGgg44fcJnjz/XQp
	NqUyXp+UeU6mOluywP5TSMkxy+gLgwZodImLm5QuJSGphzrkrRF4cOSHa2BlZOgxeowmngC0tQa
	5mA8SS2rOnzwNfIZmZ25LPaCsIo1Oey7Nxsp8IGpcWi71W7S7NeNRyIMWCJ3ctQiFgoL/q7KXaF
	Qgqt50+Sb3Kg0ovJ5EiwAQr/MjtwsHUmMErIxyHZu+i7wtUrd+ShIW/86V97lxYnB9Z351e7nst
	Sj1QzX12Sfn3DrkJRDkSRLI8ZzeYlDm5opfRvjMiH1rSyip9n5lykk/8cDlHJVcwPJ9hxZGc+o7
	XC4MjaSO3ubzgrS047Ue5xVXuLvCnHvl3/L4kL/ajqHyi+ypod+idTlOZ2jKeUz2YdGec8z0yYk
	rKDdpqlqKk2QmNOk9cq9Ikj+tcd1qiKH6eyz8nPELhUdVWAJrPTMP+K4J+kvu643esV4Lj3SWyH
	M9AIjIqvC8yfBSfs=
X-Received: by 2002:a05:6a21:ed0d:b0:3e2:b561:2b23 with SMTP id adf61e73a8af0-42cb61b1248mr6955131637.18.1797873856448;
        Mon, 21 Dec 2026 09:24:16 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.24.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:16 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Tue, 22 Dec 2026 00:23:55 +0700
Message-ID: <20261221172358.4635-3-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Implement fallible SMBus byte and word access for bound I2C clients
using the generic I/O backend infrastructure.

I2C transactions may fail due to NACK, arbitration loss, or timeout, so
use FallibleIoCapable rather than the infallible IoCapable interface.
Propagate errors returned by the I2C core to callers.

Provide smbus_io() for byte-addressed register access and standalone
word helpers for layouts not represented by the Region-based view.
Also provide smbus_read_word_swapped() for devices that transmit the
high byte of a multi-byte value first.

Restrict these operations to I2cClient<Bound>, ensuring that bus I/O is
only available while the client remains bound, and implement Sync for
I2cClient<Bound> since its exposed SMBus operations serialize through the
I2C core bus lock.

Suggested-by: Shuai Liu <847807867@qq.com>
Suggested-by: Markus Probst <markus.probst@posteo.de>
Reviewed-by: Igor Korotin <igor.korotin@linux.dev>
Tested-by: Markus Probst <markus.probst@posteo.de>
Tested-by: Bruce Robertson <brucer42@gmail.com>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 rust/kernel/i2c.rs | 243 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 242 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c830fc..25a8fa2f6329 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -13,8 +13,15 @@
     devres::Devres,
     driver,
     error::*,
+    io::{
+        FallibleIoCapable,
+        IoBackend,
+        IoBase,
+        Region, //
+    },
     of,
     prelude::*,
+    ptr::KnownSize,
     sync::aref::{
         ARef,
         AlwaysRefCounted, //
@@ -520,9 +527,15 @@ fn as_ref(&self) -> &device::Device<Ctx> {
 unsafe impl Send for I2cClient {}
 
 // SAFETY: `I2cClient` can be shared among threads because all methods of `I2cClient`
-// (i.e. `I2cClient<Normal>) are thread safe.
+// (i.e. `I2cClient<Normal>`) are thread safe.
 unsafe impl Sync for I2cClient {}
 
+// SAFETY: `I2cClient<Bound>` exposes only thread-safe `&self` operations:
+// SMBus transfers serialize via the I2C core bus lock and read only immutable
+// client fields (`adapter`, `addr`, `flags`), and dereferencing to
+// `I2cClient<Normal>` or `AsRef<Device<Bound>>` inherits their `Sync` impls.
+unsafe impl Sync for I2cClient<device::Bound> {}
+
 /// The registration of an i2c client device.
 ///
 /// This type represents the registration of a [`struct i2c_client`]. When an instance of this
@@ -573,3 +586,231 @@ unsafe impl Send for Registration {}
 // SAFETY: `Registration` offers no interior mutability (no mutation through &self
 // and no mutable access is exposed)
 unsafe impl Sync for Registration {}
+
+/// I/O backend for SMBus register access via I2C.
+///
+/// This backend implements only [`FallibleIoCapable`] and not
+/// [`crate::io::IoCapable`], because I2C/SMBus transactions can fail
+/// regardless of address validity. The infallible [`crate::io::Io::read`],
+/// [`crate::io::Io::write`], and [`crate::io::Io::update`] methods are
+/// therefore unavailable for this backend.
+pub struct I2cBackend;
+
+/// An SMBus view associated with a bound I2C client.
+///
+/// The pointer encodes a command offset and is never dereferenced as
+/// memory. Its type and, for dynamically sized targets, metadata describe
+/// the extent of the view.
+///
+/// # Invariants
+///
+/// The view is derived from the client's SMBus command region.
+/// Projections preserve the bounds of the source view.
+/// `client` remains valid and bound for the lifetime of the view.
+pub struct I2cView<'a, T: ?Sized> {
+    client: &'a I2cClient<device::Bound>,
+    ptr: *mut T,
+}
+
+impl<T: ?Sized> Copy for I2cView<'_, T> {}
+
+impl<T: ?Sized> Clone for I2cView<'_, T> {
+    #[inline]
+    fn clone(&self) -> Self {
+        *self
+    }
+}
+
+impl IoBackend for I2cBackend {
+    type View<'a, T: ?Sized + KnownSize> = I2cView<'a, T>;
+
+    #[inline]
+    fn as_ptr<'a, T: ?Sized + KnownSize>(view: Self::View<'a, T>) -> *mut T {
+        view.ptr
+    }
+
+    #[inline]
+    unsafe fn project_view<'a, T: ?Sized + KnownSize, U: ?Sized + KnownSize>(
+        view: Self::View<'a, T>,
+        ptr: *mut U,
+    ) -> Self::View<'a, U> {
+        // INVARIANT: Per safety requirement.
+        I2cView {
+            client: view.client,
+            ptr,
+        }
+    }
+}
+
+impl FallibleIoCapable<u8> for I2cBackend {
+    #[inline]
+    fn io_try_read<'a>(view: I2cView<'a, u8>) -> Result<u8> {
+        // By `I2cView`'s invariant, `addr() + 1 <= 256`, so `addr()` is at most
+        // 255 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_read_byte(reg)
+    }
+
+    #[inline]
+    fn io_try_write<'a>(view: I2cView<'a, u8>, value: u8) -> Result {
+        // By `I2cView`'s invariant, `addr() + 1 <= 256`, so `addr()` is at most
+        // 255 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_write_byte(reg, value)
+    }
+}
+
+/// The `Region<256>` view is byte-addressed. Consequently, its generic
+/// 16-bit operations reject odd command bytes and command byte `0xFF`.
+/// Devices whose command bytes each select an independent 16-bit register
+/// should use [`I2cClient::smbus_read_word`] or
+/// [`I2cClient::smbus_read_word_swapped`] directly.
+impl FallibleIoCapable<u16> for I2cBackend {
+    #[inline]
+    fn io_try_read<'a>(view: I2cView<'a, u16>) -> Result<u16> {
+        // By `I2cView`'s invariant, `addr() + 2 <= 256`, so `addr()` is at most
+        // 254 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_read_word(reg)
+    }
+
+    #[inline]
+    fn io_try_write<'a>(view: I2cView<'a, u16>, value: u16) -> Result {
+        // By `I2cView`'s invariant, `addr() + 2 <= 256`, so `addr()` is at most
+        // 254 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_write_word(reg, value)
+    }
+}
+
+impl<'a, T: ?Sized + KnownSize> IoBase<'a> for I2cView<'a, T> {
+    type Backend = I2cBackend;
+    type Target = T;
+
+    #[inline]
+    fn as_view(self) -> I2cView<'a, T> {
+        self
+    }
+}
+
+// SAFETY: The bound client borrow remains valid when the view is moved
+// between threads. The view exposes only SMBus transactions, which use
+// the I2C core's bus locking, and pointer projections that never
+// dereference the encoded address as memory. `T: Sync` preserves the
+// shared-view restriction.
+unsafe impl<T: ?Sized + Sync> Send for I2cView<'_, T> {}
+
+// SAFETY: Sharing a view permits concurrent SMBus transactions, which
+// use the I2C core's bus locking. The bound client remains valid for
+// the view's lifetime, and the encoded pointer is never dereferenced
+// as memory. `T: Sync` preserves the shared-view restriction.
+unsafe impl<T: ?Sized + Sync> Sync for I2cView<'_, T> {}
+
+impl I2cClient<device::Bound> {
+    /// Returns an I/O handle for SMBus register access on this I2C client.
+    ///
+    /// The returned handle provides fallible read and write methods for the
+    /// SMBus command byte range (`0x00..=0xFF`). A command byte is a data byte which
+    /// often selects a register on the device. The 7-bit device address is handled
+    /// separately by the I2C core.
+    ///
+    /// [`crate::io::Io::try_read16`] and
+    /// [`crate::io::Io::try_write16`] on the returned handle reject
+    /// odd offsets because the [`Region`]-based bounds check requires
+    /// `offset % 2 == 0`. This model does not cover every SMBus register layout,
+    /// including layouts where auto-increment or auto-decrement results in command
+    /// bytes that appear unaligned. Use [`Self::smbus_read_word`] or
+    /// [`Self::smbus_read_word_swapped`] for word access at an odd command byte.
+    #[inline]
+    pub fn smbus_io(&self) -> I2cView<'_, Region<256>> {
+        // INVARIANT: The view borrows this bound client and covers the 256-byte
+        // SMBus command region.
+        //
+        // The provenance-free pointer encodes a command offset rather than a
+        // memory address. Its initial address is zero, and the region metadata
+        // supplies the length used for bounds checks. Projections select command
+        // offsets; SMBus accessors extract those offsets without dereferencing
+        // the pointer.
+        I2cView {
+            client: self,
+            ptr: Region::<256>::ptr_from_raw_parts_mut(core::ptr::without_provenance_mut(0), 256),
+        }
+    }
+
+    #[inline]
+    fn smbus_read_byte(&self, reg: u8) -> Result<u8> {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_read_byte_data` accepts any u8 command byte.
+        let ret = unsafe { bindings::i2c_smbus_read_byte_data(self.as_raw(), reg) };
+        to_result(ret)?;
+        Ok(ret as u8)
+    }
+
+    #[inline]
+    fn smbus_write_byte(&self, reg: u8, value: u8) -> Result {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_write_byte_data` accepts any u8 command byte and value.
+        let ret = unsafe { bindings::i2c_smbus_write_byte_data(self.as_raw(), reg, value) };
+        to_result(ret)
+    }
+
+    /// Reads the 16-bit SMBus word value returned for a command.
+    ///
+    /// Wraps `i2c_smbus_read_word_data`. The `reg` parameter is the SMBus
+    /// command byte (`0x00..=0xFF`), a data byte which often selects a register on
+    /// the device. SMBus transmits the low byte first.
+    ///
+    /// Use [`Self::smbus_read_word_swapped`] for devices that transmit the
+    /// high byte of a multi-byte value first.
+    ///
+    /// Returns `Err` if the bus transaction fails, for example because of a
+    /// NACK, arbitration loss, or timeout.
+    #[inline]
+    pub fn smbus_read_word(&self, reg: u8) -> Result<u16> {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_read_word_data` is safe to call with any valid client
+        // pointer and any u8 command byte.
+        let ret = unsafe { bindings::i2c_smbus_read_word_data(self.as_raw(), reg) };
+        to_result(ret)?;
+        Ok(ret as u16)
+    }
+
+    #[inline]
+    fn smbus_write_word(&self, reg: u8, value: u16) -> Result {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_write_word_data` accepts any u8 command byte and u16 value.
+        let ret = unsafe { bindings::i2c_smbus_write_word_data(self.as_raw(), reg, value) };
+        to_result(ret)
+    }
+
+    /// Reads a 16-bit word from an SMBus command and swaps its two bytes.
+    ///
+    /// Wraps `i2c_smbus_read_word_data` and applies [`u16::swap_bytes`] to the
+    /// result. The `reg` parameter is the SMBus command byte (`0x00..=0xFF`), a data
+    /// byte which often selects a register on the device.
+    ///
+    /// SMBus transmits the low byte first. This method swaps the returned bytes
+    /// for devices that transmit the high byte of a multi-byte value first.
+    ///
+    /// Returns `Err` if the bus transaction fails, for example because of a
+    /// NACK, arbitration loss, or timeout.
+    ///
+    /// # Examples
+    ///
+    /// ```no_run
+    /// use kernel::{device::Bound, i2c::I2cClient, prelude::*};
+    ///
+    /// # fn test(client: &I2cClient<Bound>) -> Result<u16> {
+    /// // Read a word from a device that transmits its high byte first.
+    /// client.smbus_read_word_swapped(0x0c)
+    /// # }
+    /// ```
+    #[inline]
+    pub fn smbus_read_word_swapped(&self, reg: u8) -> Result<u16> {
+        self.smbus_read_word(reg).map(u16::swap_bytes)
+    }
+}
-- 
2.50.0

