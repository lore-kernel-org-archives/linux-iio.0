Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742001;
	b=Rm7v2Iem5ZKFzoNSsDOZ5Zivg/ZE4GaSAkLvsXY6O7BCTFefJhRVJ6u51q6Gjm7Q+3OR
	 4iGa4X9S+RMVeiOBjlGezeToawwVW65dQqDBv5yxP7ujiTsYxh9o0UQoytXagg7hoSiRt
	 wC4Mo9BAYDpdVgy6GTaA0smL6LoIdITG840AgbOsbozeLNYPmCNgjRdTOLqr9FgU7zuMC
	 quNHNfwd/1ksnLjoULzdk6gwmOgIvXOJJmCcZMFwSXx+f8f9xFu39HrFJJnsmxgfBj5xj
	 yq2o2c2/q663Wy8VubeysQNNjV4pDHr15swGEjbUB8CJyGPKfOpPnw3S+lLD2YRGnFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742001;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W/qSAhUotLUrWEtUEeknBZVUTrK8dcC4SXpN23D20cM=;
	b=BlyPP9fyO/J5/hRkoIN1tfPpbN1MXaGPYxnAFeHRR4hVgG2J+q4KhrwJ/bJ4y78TT2r6
	 +i1FqKAl/RxZnoIN2zkalHADa1b1WxBx1KrRxhaeTWSG2uJR0vMCvtft3a68tyG7mU0pN
	 Whccx8VO5zYR5FVD9fPHJWzHMRIQme6DX2HxUaHvCDxcGLDQGuh915WOR+cFs7qGqSY27
	 wmOAa6pr8hg4CZTOJaoHsM1TQ2tVAoLdsesUIDgSfHzyUOPy4TPs0C+KG0oNX8zCk9w9D
	 NzjXaKlkyE55n9cs3w2YfJFq/yfmnjA3PxoGi3O9K00dvqYtGqedlKOgkAtsGce0Rig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY1MgThY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381BA606A31F;
	Thu, 31 Dec 2026 18:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY1MgThY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286551F000C4;
	Thu, 31 Dec 2026 18:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798742000;
	bh=W/qSAhUotLUrWEtUEeknBZVUTrK8dcC4SXpN23D20cM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aY1MgThYwEAUdk4J/yv4eOuthAHF2MCtprV4s+k0wOg9l9nz8EP+fIhCN5yRMhfHg
	 k0TIDfbMIgIlZDnn45Ho3rgtnLAl9fffBUriPEtBCPBhgPBF9WRnITg5yXNh/ETVv2
	 Bn/NbM0Z5aJxZ6Kgn686QLuXbbGo32pIUJx2UmJPJ2NRPqU3zzIALDEYW37GNMidd/
	 1fkUfXhcTLfoBliZgQUb+wxuqUoInuRaVpyAjb8Fv4ePd05PBrqUpMm9AEJsh18iCx
	 TcqzP8PfiozX+RpHcNsI3/Y32L1/gPWIcD07YgxcmILp79WAaVyB8u3khLlDfkLzZk
	 BzodqerxEyAlg==
Date: Thu, 31 Dec 2026 18:33:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>,
 Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Daniel Almeida
 <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, Mark
 Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, Randy Dunlap
 <rdunlap@infradead.org>, Markus Probst <markus.probst@posteo.de>, Bruce
 Robertson <brucer42@gmail.com>, Shuai Liu <847807867@qq.com>,
 linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org,
 rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v9 3/4] rust: add minimal IIO subsystem abstractions
Message-ID: <20261231183309.7008d6ab@jic23-hlaptop>
In-Reply-To: <20261221172358.4635-4-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
	<20261221172358.4635-4-muchamadcoirulanwar@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 00:23:56 +0700
Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com> wrote:

> Add minimal Rust abstractions needed to register direct-mode IIO
> devices exposing read_raw channel information, and clarify the
> iio_info.read_raw kernel-doc in include/linux/iio/iio.h.
> 
> Provide a type-safe IioChanInfo selector, IioVal return types, and an
> IioDriver trait. Add a C callback trampoline that validates the channel
> information selector, invokes the Rust driver, and converts IioVal into
> the representation expected by the IIO core. Access iio_dev private data
> through a rust_helper_iio_priv() helper in rust/helpers/iio.c.
> 
> Use typestate to distinguish unregistered and registered devices.
> Registration is unsafe (requiring the registered device not to be leaked
> via mem::forget) and returns an owned registered device bound to the
> parent lifetime, whose destructor unregisters it before destroying its
> Rust private data and releasing the allocation reference.
> 
> Allow private data to borrow resources tied to the bound parent
> lifetime. This lets drivers capture bus-specific resources during probe
> and use them directly from subsystem callbacks without recovering them
> from a generic parent device.
> 
> Accept only INDIO_DIRECT_MODE, gate the module under #[cfg(CONFIG_IIO)]
> to support modular builds (IIO=m), and add MAINTAINERS entries for IIO
> Rust support.
> 
> Suggested-by: Shuai Liu <847807867@qq.com>
> Co-developed-by: Igor Korotin <igor.korotin@linux.dev>
> Signed-off-by: Igor Korotin <igor.korotin@linux.dev>
> Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Another holiday passes and sadly the patch boom due to AI means I still
have only a very vague grasp of rust syntax etc.

Anyhow can't see that changing soon so I'll be relying on some tags from
the Rust community before I merge this.

My main comment is I'd like to merge the c header change independently
as it seems like a good bit of docs improvement.

The other one is an esoteric bit of IIO that I'm not sure matter to
rust drivers and definitely doesn't matter to I2C ones that aren't
opting in to DMA safe buffers.

Jonathan

>  
>  IIO CORE KUNIT TESTS
> diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
> index 9b63785d5aec..e2ffb2b35126 100644
> --- a/include/linux/iio/iio.h
> +++ b/include/linux/iio/iio.h
> @@ -450,8 +450,10 @@ struct iio_trigger; /* forward declaration */
>   * @read_raw:		function to request a value from the device.
>   *			mask specifies which value. Note 0 means a reading of
>   *			the channel in question.  Return value will specify the
> - *			type of value returned by the device. val and val2 will
> - *			contain the elements making up the returned value.
> + *			type of value returned by the device. val and val2
> + *			point to writable integer storage valid for the
> + *			duration of the callback. The return value determines
> + *			which outputs contain meaningful data.

If you end up doing a v10, please pull this out as a separate patch. It is a good
clarification of what is going on.

>   * @read_raw_multi:	function to return values from the device.
>   *			mask specifies which value. Note 0 means a reading of
>   *			the channel in question.  Return value will specify the
> diff --git a/rust/kernel/iio.rs b/rust/kernel/iio.rs
> new file mode 100644
> index 000000000000..43b384230137
> --- /dev/null
> +++ b/rust/kernel/iio.rs
> @@ -0,0 +1,522 @@



> +impl<'parent, T: IioDriver> Device<'parent, T> {
> +    // All remaining fields are optional pointers or callback slots initialized
> +    // to NULL via `pin_init::zeroed()`, which the IIO core checks before use.
> +    const VTABLE: iio_info = iio_info {
> +        read_raw: Some(read_raw_callback::<T>),
> +        ..pin_init::zeroed()
> +    };
> +
> +    /// Allocates an unregistered IIO device and initializes its driver data
> +    /// in place.
> +    ///
> +    /// `parent` becomes the IIO device's parent. `name` supplies its name.
> +    /// Only `INDIO_DIRECT_MODE` is supported.
> +    ///
> +    /// Returns `EINVAL` if `modes` is not `INDIO_DIRECT_MODE`, if the
> +    /// private-data size or channel count cannot be represented by the
> +    /// corresponding C type, if `T` is zero-sized, if the channel list is
> +    /// empty, or if the private storage is not suitably aligned.
> +    /// Allocation and initialization errors are propagated.
> +    ///
> +    /// Call [`UnregisteredDevice::register`] to register the device.
> +    pub fn build_device<E>(
> +        parent: &'parent device::Device<Bound>,
> +        name: &'static CStr,
> +        modes: u32,
> +        init: impl PinInit<T, E>,
> +    ) -> Result<UnregisteredDevice<'parent, T>>
> +    where
> +        Error: From<E>,
> +    {
> +        if modes != INDIO_DIRECT_MODE {
> +            return Err(EINVAL);
> +        }
> +
> +        let modes = c_int::try_from(modes).map_err(|_| EINVAL)?;
> +
> +        let priv_size = c_int::try_from(size_of::<T>()).map_err(|_| EINVAL)?;
> +        if priv_size == 0 {
> +            return Err(EINVAL);
> +        }
> +
> +        // SAFETY: `parent.as_raw()` returns a valid `struct device` pointer.
> +        // `iio_device_alloc` allocates an `iio_dev` with `sizeof(T)` bytes of
> +        // private data. Returns NULL on failure.
> +        let indio_dev = unsafe { iio_device_alloc(parent.as_raw(), priv_size) };
> +        if indio_dev.is_null() {
> +            return Err(ENOMEM);
> +        }
> +
> +        // SAFETY: `indio_dev` is non-null and was allocated by
> +        // `iio_device_alloc` with `priv_size > 0`, so `iio_priv()` returns a
> +        // non-null pointer to zeroed memory (`kzalloc`) sized for `T`.
> +        let priv_ptr = unsafe { iio_priv(indio_dev).cast::<T>() };
> +        if !priv_ptr.is_aligned() {
> +            // SAFETY: `indio_dev` was allocated by `iio_device_alloc` and `priv_`
> +            // has not been initialized, so no destructor needs to run.
> +            unsafe { iio_device_free(indio_dev) };
> +            return Err(EINVAL);
> +        }
> +
> +        // SAFETY: `priv_ptr` is aligned and points to exclusively owned storage

Perhaps say how it is aligned. Key is it's aligned to ARCH_DMA_MINALIGN.
Maybe that doesn't matter for how the rust use of buses will occur but it is how
we deal with embedding DMA safe buffers in there.  I'm going to guess that might
never be relevant for rust divers but maybe it is?

> +        // large enough for `T`. The private data remains at a fixed address in
> +        // the separate IIO allocation until it is dropped. On initialization
> +        // failure, the error path only frees the allocation.
> +        let init_result = unsafe { pin_init::raw_try_init(priv_ptr, init) };
> +        if let Err(e) = init_result {
> +            // SAFETY: `pin_init` guarantees partial-init rollback internally.
> +            // `priv_` memory was not fully initialized, so we only free the
> +            // container without running `T`'s destructor.
> +            unsafe { iio_device_free(indio_dev) };
> +            return Err(Error::from(e));
> +        }
> +        // SAFETY: `priv_ptr` is now fully initialized. We set up the IIO
> +        // device fields:
> +        // - `name` and `channels` provide static storage references.
> +        // - The caller of `register()` must uphold the publication lifetime
> +        //   requirements for module-backed metadata and its referenced storage.
> +        // - The reference to `VTABLE` is promoted to static storage.
> +        // - `modes` was checked to be `INDIO_DIRECT_MODE`, so registration
> +        //   does not expose unsupported buffer or trigger paths.
> +        // - `T`'s `IioDriver` safety contract guarantees that the channel
> +        //   specifications and their referenced storage satisfy the IIO
> +        //   core's requirements.
> +        unsafe {
> +            (*indio_dev).name = name.as_char_ptr();
> +            (*indio_dev).info = &Self::VTABLE;
> +            (*indio_dev).channels = channels.as_ptr();
> +            (*indio_dev).num_channels = num_channels;
> +            (*indio_dev).modes = modes;
> +        }
> +
> +        Ok(UnregisteredDevice { device })
> +    }
> +}


