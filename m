Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146893;
	b=jT6Yeaci/fQ2ks+cIfBxBxnve3GV+fJPpBRH5rlTJ65lCxl2wMUh3S+ZswUcysxPC1aU
	 n4Br8Txs3wAvfwTjPnMkK8TwMk1E5c6jv0afupE4OeZKxfkyZIOcPe5jCrvFpozl/ArF3
	 2oST6u4zdOWm8Lylh66kST4n/AvyiBVrF7CcWbFe75XJ6D4BedQZ3Ww6lcJFzPS9JveD+
	 1kesP3OkaGdDQuTqaaO1DvY/azBEKEFg4ddgcl9M93BGJspMaEqTy4hL1rih4NFZu0b8J
	 HmzBjtVoIAld6azgBm4g7p/xzza1nK10Z05iGxgZhbqA1Veo30GIKvXr1sZxC3m5eGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=Zih3pc8t/XugWBDLgkYXlR8i5uT08nCiMAhGY8iS8+I=;
	b=fhylgHf5zh0x7ey2gkUxRSj/vV4M68D5YAyYYcA/3NifwQwe/g+PZbe5OApAAh6J5vet
	 Oxy4lfAIabiETF7I7kG/nOH59HkMI3SM4D8ATYNW9/288NFZDvp3cfzhjJn+C7qrfKrTO
	 ScSJBetbzylvxULDQpu18NcXbJbt40jpdPHycqWGdVlQdEWBQgxQId83QX++vVc7vWIil
	 u+MXBjUS1hEAlIYa5LHLiEFiJDGWhdq9nP/gjZrvlNIBGvMV4Nag5GqyI7rzGFrzGXPwc
	 vJ8M7WQwOHxXkBvmpg9WWOoXsoxqngvnW+wBQAzEqmX6yKBMWWJ1RR+QtuDOkmuO6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=TNIvmIzS;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09F2606A32C
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 17:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=TNIvmIzS
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 0B96A240108
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 18:41:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796146891;
	bh=Zih3pc8t/XugWBDLgkYXlR8i5uT08nCiMAhGY8iS8+I=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=TNIvmIzS5k+JXlv+f9Kml1sk93EXvbTqN5qfi+fCojbSN8G64dQc/+6P5guAOnHZI
	 tCcKsa3OExdqwNNyUqFirbJTDYwYg2hnMxl4IcdM3Imzb8DHj247R9gx06PK/7Y1iV
	 Ea4YJgWIg9UN2snvRMk4Iv+7SeTW2hojdwc5tRQz9HQs5EYqIFzZIuQyDvgEfV+usu
	 AYLz34g9b2odHd9PLwlxNH3ONik+mlkZu8zUOv0f9n1HxvDyxuWrSN7RVGF44TKLQK
	 8yNFdNFgKi0UyEp0qeU24Vn0b2aKF/q25uQhwvJWnzJm1HVtOY0X54Mfw0reU/P6xD
	 7iM0/hVLLTg5Q==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jf7VH5TMpz9rxD;
	Tue,  1 Dec 2026 18:41:27 +0100 (CET)
Message-ID: <1e83eaf5024e0da010cb9f7d118303f4c848740b.camel@posteo.de>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via
 IoBackend
From: Markus Probst <markus.probst@posteo.de>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron
	 <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Igor Korotin
	 <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=	
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andi Shyti	
 <andi.shyti@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>, Joshua
 Crofts <crofts@kernel.org>,  Shuai Liu <847807867@qq.com>,
 linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 17:41:30 +0000
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
	 <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-LFzGMxqsNpbYQl5YFmIm"
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-LFzGMxqsNpbYQl5YFmIm
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2026-12-01 at 23:55 +0700, Muchamad Coirul Anwar wrote:
> Implement fallible SMBus byte and word access for bound I2C clients
> using the generic I/O backend infrastructure.
>=20
> I2C transactions may fail due to NACK, arbitration loss, or timeout, so
> use FallibleIoCapable rather than the infallible IoCapable interface.
> Propagate errors returned by the I2C core to callers.
>=20
> Provide smbus_io() for byte-addressed register access and standalone
> word helpers for layouts not represented by the Region-based view.
> Also provide smbus_read_word_swapped() for devices that transmit the
> high byte of a multi-byte value first.
>=20
> Restrict these operations to I2cClient<Bound>, ensuring that bus I/O is
> only available while the client remains bound, and implement Sync for
> I2cClient<Bound> since its exposed SMBus operations serialize through the
> I2C core bus lock.
>=20
> Suggested-by: Shuai Liu <847807867@qq.com>
> Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B=
70907@qq.com/
> Suggested-by: Markus Probst <markus.probst@posteo.de>
> Link: https://lore.kernel.org/all/947615fd284c416891ac6de5d16cdd00ec5267a=
b.camel@posteo.de/
> Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> ---
> Igor reviewed this patch in v7, but since I added `Sync` on
> `I2cClient<device::Bound>` and updated some docs afterward, I did not
> carry his `Reviewed-by:` tag forward. Another review would be
> appreciated.
>=20
>  rust/kernel/i2c.rs | 243 ++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 242 insertions(+), 1 deletion(-)
>=20
> diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
> index b4ff25c830fc..25a8fa2f6329 100644
> --- a/rust/kernel/i2c.rs
> +++ b/rust/kernel/i2c.rs
> @@ -13,8 +13,15 @@
>      devres::Devres,
>      driver,
>      error::*,
> +    io::{
> +        FallibleIoCapable,
> +        IoBackend,
> +        IoBase,
> +        Region, //
> +    },
>      of,
>      prelude::*,
> +    ptr::KnownSize,
>      sync::aref::{
>          ARef,
>          AlwaysRefCounted, //
> @@ -520,9 +527,15 @@ fn as_ref(&self) -> &device::Device<Ctx> {
>  unsafe impl Send for I2cClient {}
> =20
>  // SAFETY: `I2cClient` can be shared among threads because all methods o=
f `I2cClient`
> -// (i.e. `I2cClient<Normal>) are thread safe.
> +// (i.e. `I2cClient<Normal>`) are thread safe.
>  unsafe impl Sync for I2cClient {}
> =20
> +// SAFETY: `I2cClient<Bound>` exposes only thread-safe `&self` operation=
s:
> +// SMBus transfers serialize via the I2C core bus lock and read only imm=
utable
> +// client fields (`adapter`, `addr`, `flags`), and dereferencing to
> +// `I2cClient<Normal>` or `AsRef<Device<Bound>>` inherits their `Sync` i=
mpls.
> +unsafe impl Sync for I2cClient<device::Bound> {}
> +
>  /// The registration of an i2c client device.
>  ///
>  /// This type represents the registration of a [`struct i2c_client`]. Wh=
en an instance of this
> @@ -573,3 +586,231 @@ unsafe impl Send for Registration {}
>  // SAFETY: `Registration` offers no interior mutability (no mutation thr=
ough &self
>  // and no mutable access is exposed)
>  unsafe impl Sync for Registration {}
> +
> +/// I/O backend for SMBus register access via I2C.
> +///
> +/// This backend implements only [`FallibleIoCapable`] and not
> +/// [`crate::io::IoCapable`], because I2C/SMBus transactions can fail
> +/// regardless of address validity. The infallible [`crate::io::Io::read=
`],
> +/// [`crate::io::Io::write`], and [`crate::io::Io::update`] methods are
> +/// therefore unavailable for this backend.
> +pub struct I2cBackend;
> +
> +/// An SMBus view associated with a bound I2C client.
> +///
> +/// The pointer encodes a command offset and is never dereferenced as
> +/// memory. Its type and, for dynamically sized targets, metadata descri=
be
> +/// the extent of the view.
> +///
> +/// # Invariants
> +///
> +/// The view is derived from the client's SMBus command region.
> +/// Projections preserve the bounds of the source view.
> +/// `client` remains valid and bound for the lifetime of the view.
> +pub struct I2cView<'a, T: ?Sized> {
> +    client: &'a I2cClient<device::Bound>,
> +    ptr: *mut T,
> +}
> +
> +impl<T: ?Sized> Copy for I2cView<'_, T> {}
> +
> +impl<T: ?Sized> Clone for I2cView<'_, T> {
> +    #[inline]
> +    fn clone(&self) -> Self {
> +        *self
> +    }
> +}
> +
> +impl IoBackend for I2cBackend {
> +    type View<'a, T: ?Sized + KnownSize> =3D I2cView<'a, T>;
> +
> +    #[inline]
> +    fn as_ptr<'a, T: ?Sized + KnownSize>(view: Self::View<'a, T>) -> *mu=
t T {
> +        view.ptr
> +    }
> +
> +    #[inline]
> +    unsafe fn project_view<'a, T: ?Sized + KnownSize, U: ?Sized + KnownS=
ize>(
> +        view: Self::View<'a, T>,
> +        ptr: *mut U,
> +    ) -> Self::View<'a, U> {
> +        // INVARIANT: Per safety requirement.
> +        I2cView {
> +            client: view.client,
> +            ptr,
> +        }
> +    }
> +}
> +
> +impl FallibleIoCapable<u8> for I2cBackend {
> +    #[inline]
> +    fn io_try_read<'a>(view: I2cView<'a, u8>) -> Result<u8> {
> +        // By `I2cView`'s invariant, `addr() + 1 <=3D 256`, so `addr()` =
is at most
> +        // 255 and the `as u8` cast is lossless.
> +        let reg =3D Self::as_ptr(view).addr() as u8;
> +        view.client.smbus_read_byte(reg)
> +    }
> +
> +    #[inline]
> +    fn io_try_write<'a>(view: I2cView<'a, u8>, value: u8) -> Result {
> +        // By `I2cView`'s invariant, `addr() + 1 <=3D 256`, so `addr()` =
is at most
> +        // 255 and the `as u8` cast is lossless.
> +        let reg =3D Self::as_ptr(view).addr() as u8;
> +        view.client.smbus_write_byte(reg, value)
> +    }
> +}
> +
> +/// The `Region<256>` view is byte-addressed. Consequently, its generic
> +/// 16-bit operations reject odd command bytes and command byte `0xFF`.
> +/// Devices whose command bytes each select an independent 16-bit regist=
er
> +/// should use [`I2cClient::smbus_read_word`] or
> +/// [`I2cClient::smbus_read_word_swapped`] directly.
> +impl FallibleIoCapable<u16> for I2cBackend {
> +    #[inline]
> +    fn io_try_read<'a>(view: I2cView<'a, u16>) -> Result<u16> {
> +        // By `I2cView`'s invariant, `addr() + 2 <=3D 256`, so `addr()` =
is at most
> +        // 254 and the `as u8` cast is lossless.
> +        let reg =3D Self::as_ptr(view).addr() as u8;
> +        view.client.smbus_read_word(reg)
> +    }
> +
> +    #[inline]
> +    fn io_try_write<'a>(view: I2cView<'a, u16>, value: u16) -> Result {
> +        // By `I2cView`'s invariant, `addr() + 2 <=3D 256`, so `addr()` =
is at most
> +        // 254 and the `as u8` cast is lossless.
> +        let reg =3D Self::as_ptr(view).addr() as u8;
> +        view.client.smbus_write_word(reg, value)
> +    }
> +}
> +
> +impl<'a, T: ?Sized + KnownSize> IoBase<'a> for I2cView<'a, T> {
> +    type Backend =3D I2cBackend;
> +    type Target =3D T;
> +
> +    #[inline]
> +    fn as_view(self) -> I2cView<'a, T> {
> +        self
> +    }
> +}
> +
> +// SAFETY: The bound client borrow remains valid when the view is moved
> +// between threads. The view exposes only SMBus transactions, which use
> +// the I2C core's bus locking, and pointer projections that never
> +// dereference the encoded address as memory. `T: Sync` preserves the
> +// shared-view restriction.
> +unsafe impl<T: ?Sized + Sync> Send for I2cView<'_, T> {}
> +
> +// SAFETY: Sharing a view permits concurrent SMBus transactions, which
> +// use the I2C core's bus locking. The bound client remains valid for
> +// the view's lifetime, and the encoded pointer is never dereferenced
> +// as memory. `T: Sync` preserves the shared-view restriction.
> +unsafe impl<T: ?Sized + Sync> Sync for I2cView<'_, T> {}
> +
> +impl I2cClient<device::Bound> {
> +    /// Returns an I/O handle for SMBus register access on this I2C clie=
nt.
> +    ///
> +    /// The returned handle provides fallible read and write methods for=
 the
> +    /// SMBus command byte range (`0x00..=3D0xFF`). A command byte is a =
data byte which
> +    /// often selects a register on the device. The 7-bit device address=
 is handled
> +    /// separately by the I2C core.
> +    ///
> +    /// [`crate::io::Io::try_read16`] and
> +    /// [`crate::io::Io::try_write16`] on the returned handle reject
> +    /// odd offsets because the [`Region`]-based bounds check requires
> +    /// `offset % 2 =3D=3D 0`. This model does not cover every SMBus reg=
ister layout,
> +    /// including layouts where auto-increment or auto-decrement results=
 in command
> +    /// bytes that appear unaligned. Use [`Self::smbus_read_word`] or
> +    /// [`Self::smbus_read_word_swapped`] for word access at an odd comm=
and byte.
> +    #[inline]
> +    pub fn smbus_io(&self) -> I2cView<'_, Region<256>> {
> +        // INVARIANT: The view borrows this bound client and covers the =
256-byte
> +        // SMBus command region.
> +        //
> +        // The provenance-free pointer encodes a command offset rather t=
han a
> +        // memory address. Its initial address is zero, and the region m=
etadata
> +        // supplies the length used for bounds checks. Projections selec=
t command
> +        // offsets; SMBus accessors extract those offsets without derefe=
rencing
> +        // the pointer.
> +        I2cView {
> +            client: self,
> +            ptr: Region::<256>::ptr_from_raw_parts_mut(core::ptr::withou=
t_provenance_mut(0), 256),
> +        }
> +    }
> +
> +    #[inline]
> +    fn smbus_read_byte(&self, reg: u8) -> Result<u8> {
> +        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_clie=
nt`
> +        // pointer as guaranteed by the type invariant of `I2cClient`.
> +        // `i2c_smbus_read_byte_data` accepts any u8 command byte.
> +        let ret =3D unsafe { bindings::i2c_smbus_read_byte_data(self.as_=
raw(), reg) };
> +        to_result(ret)?;
> +        Ok(ret as u8)
> +    }
> +
> +    #[inline]
> +    fn smbus_write_byte(&self, reg: u8, value: u8) -> Result {
> +        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_clie=
nt`
> +        // pointer as guaranteed by the type invariant of `I2cClient`.
> +        // `i2c_smbus_write_byte_data` accepts any u8 command byte and v=
alue.
> +        let ret =3D unsafe { bindings::i2c_smbus_write_byte_data(self.as=
_raw(), reg, value) };
> +        to_result(ret)
> +    }
> +
> +    /// Reads the 16-bit SMBus word value returned for a command.
> +    ///
> +    /// Wraps `i2c_smbus_read_word_data`. The `reg` parameter is the SMB=
us
> +    /// command byte (`0x00..=3D0xFF`), a data byte which often selects =
a register on
> +    /// the device. SMBus transmits the low byte first.
> +    ///
> +    /// Use [`Self::smbus_read_word_swapped`] for devices that transmit =
the
> +    /// high byte of a multi-byte value first.
> +    ///
> +    /// Returns `Err` if the bus transaction fails, for example because =
of a
> +    /// NACK, arbitration loss, or timeout.
> +    #[inline]
> +    pub fn smbus_read_word(&self, reg: u8) -> Result<u16> {
> +        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_clie=
nt`
> +        // pointer as guaranteed by the type invariant of `I2cClient`.
> +        // `i2c_smbus_read_word_data` is safe to call with any valid cli=
ent
> +        // pointer and any u8 command byte.
> +        let ret =3D unsafe { bindings::i2c_smbus_read_word_data(self.as_=
raw(), reg) };
> +        to_result(ret)?;
> +        Ok(ret as u16)
> +    }
> +
> +    #[inline]
> +    fn smbus_write_word(&self, reg: u8, value: u16) -> Result {
> +        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_clie=
nt`
> +        // pointer as guaranteed by the type invariant of `I2cClient`.
> +        // `i2c_smbus_write_word_data` accepts any u8 command byte and u=
16 value.
> +        let ret =3D unsafe { bindings::i2c_smbus_write_word_data(self.as=
_raw(), reg, value) };
> +        to_result(ret)
> +    }
> +
> +    /// Reads a 16-bit word from an SMBus command and swaps its two byte=
s.
> +    ///
> +    /// Wraps `i2c_smbus_read_word_data` and applies [`u16::swap_bytes`]=
 to the
> +    /// result. The `reg` parameter is the SMBus command byte (`0x00..=
=3D0xFF`), a data
> +    /// byte which often selects a register on the device.
> +    ///
> +    /// SMBus transmits the low byte first. This method swaps the return=
ed bytes
> +    /// for devices that transmit the high byte of a multi-byte value fi=
rst.
> +    ///
> +    /// Returns `Err` if the bus transaction fails, for example because =
of a
> +    /// NACK, arbitration loss, or timeout.
> +    ///
> +    /// # Examples
> +    ///
> +    /// ```no_run
> +    /// use kernel::{device::Bound, i2c::I2cClient, prelude::*};
> +    ///
> +    /// # fn test(client: &I2cClient<Bound>) -> Result<u16> {
> +    /// // Read a word from a device that transmits its high byte first.
> +    /// client.smbus_read_word_swapped(0x0c)
> +    /// # }
> +    /// ```
> +    #[inline]
> +    pub fn smbus_read_word_swapped(&self, reg: u8) -> Result<u16> {
> +        self.smbus_read_word(reg).map(u16::swap_bytes)
> +    }
> +}

Tested-by: Markus Probst <markus.probst@posteo.de>

Thanks
- Markus Probst


--=-LFzGMxqsNpbYQl5YFmIm
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsPBscbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSdi4P/1gGSTmkWeO5tVYmMaw8
Snt8kTXEu/dCFQ/mtUi86t+lxqRcnozSZon+XU+OvdwpS907T5+BZ8YiydSYlCgb
OQ8mtvd/kRPkDeXNFMhbaDkv8wH9SSL/uM10Dub3Kkf1KfXkg/M6ikoTv85VsooM
TIQyOhd05M/sUZ0n9VxZgTR4zwAO7FWZK9iEKqGC9cbKIOMnVRW07h0sHPVnmw/Q
gTPpNQeUp0r1/AyQiYTzjMKxSvYZ7d87WTWDaJ7Lz5r34K7D7oZudA6YnwZmy1+G
+SRw9Dvof9c0DJd38QYtWIJFDDEKHESAjcZ8C2RZU0cH+yVlKgi1sYYxxJwRM6DB
mWgcIBIvjZwMgaEW0HyL6zp5fcTpC2mmi6c4qpla2I1uP1rtraNp/fjwxAf90qoj
U2sCuJMdVFScbNoZWrDKN2tDfoc5ZScL7MRQ9v5OJ/d7+MPXh8ZUaQS0XMPRSRIc
sVophCBnF/u7gy10QqTzLQmDNviWLAEqHz0gpJiy/9DfZc2BZkBSNh1FJtm03uY+
Av/aomMtoDhPqK7b3vIcBS3lfws3MxvfjsYthDmFvShNW/FL5UGMFDCX+C5eDDdb
1KevTVZ0QOPa7H5lQ11LbkHFVWRQ92+1ra48kEnN5PHmNsTRqeroW1P4HD7mnmZD
vGpqmKwcUE2dAKe3ld1VnKIO
=KAr/
-----END PGP SIGNATURE-----

--=-LFzGMxqsNpbYQl5YFmIm--
