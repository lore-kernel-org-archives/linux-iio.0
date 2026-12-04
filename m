Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414634;
	b=yvQU+82lUqi/DJf4tD/Dx1Rw5z9WuqVQsb9NHUK5LgejRYfL8m1HxTWVQZfQbEYzBU2d
	 3lZFGBWEliO7JfXMc55AJs07KJFdOhAjcsNJcNoMmecBxdAHCTxJE8bBg/pdV7kpohh0q
	 4gLKPm025ohsIpwQohflR4rOO3LlgZGTVdMXxke2MTHT/kYcF1Fw7n0NMKxUj9BmwD6PU
	 ue8Yo8/fOzPHfFPuJKnOVLqxlpNn0m8O5fg5pIYFY4oRAen0rvQ2j5GNR8ExUTCS9bkAG
	 ybYDglSbdZBUUqlhT+Fjrs4KGx/CXhSvGRoIdQRexKfwINEEPpwNo06wtfR64CFKHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ztWsWpF8RVetU4VLkWCY8jJJVbSIKICBPuoOhmu1/nE=;
	b=tqk0PD8qUaFK+xkP7OMDRZiUv12HDcZGbu0iJbJi6EhgL0+nyItjqfdFgvYuWYWvA9d7
	 Y1M7+VYVRBYY0GlV/ot0Y82Ew3OyWfFWaE6Pov4iLGJfVq3n4zOBUrohNKQCZcUYZpIDY
	 gPnD09ti7sqRWIa3dWLpjwbySRHT7Aok5RIURhxAkjJMZQxwqr/w2YXaHyphYAZR9XVw/
	 JOv9/f9Duy7GCKBMguBkzBlBXB6tUJ+KxxcTUL+l6R4pc5SGKJtEY3x5KaaBHGSvp6x5P
	 Q4MNRlUwMQOQMgRXiMiPtp+Y89iAeGPlNrDlgNyWhNSil7QgPkm+F9xW2EOrvLDVg4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnMPLosE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDBF606A32D;
	Fri,  4 Dec 2026 20:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnMPLosE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AFD1F0093B;
	Fri,  4 Dec 2026 20:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414634;
	bh=ztWsWpF8RVetU4VLkWCY8jJJVbSIKICBPuoOhmu1/nE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MnMPLosEvjIbde8NLOjm7+Z6ls+u42m6BWv4tEj94SOvGkAaZ6ofAkLF6NUuxmEId
	 WJHU3ZyjgK2laU4738cbwtKQZjV/OmjH9pyR5cIxwxvPNrGHdIrDJXyrQ8sy3bmyra
	 Zq5+pmxmNrTLozxjXdmQovUWOv2e/rTuqerisTGPRUgUcxKQEsFDFij3CH3bVYWklz
	 VKxRNECNg6CrHjWWETRnQytnO0Qfy6UiCUHkhr2HhFP+LdX1bpFBqSGpmzh/FjrmZu
	 4XybU09+NWr5fx6wLp6/YduKKTgRJnQpCqPlWj4Rafpkr/XGlXMU423B2Q33qFalit
	 ZNcI/4Gz3tq9g==
Date: Fri, 4 Dec 2026 20:03:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Miguel Ojeda
 <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich
 <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, Alice Ryhl
 <aliceryhl@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, Mark
 Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Shuai Liu
 <847807867@qq.com>, linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org,
 rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams
 AS5600
Message-ID: <20261204200344.0d979b1d@jic23-hlaptop>
In-Reply-To: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
	<d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
	<CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
	<877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri, 4 Dec 2026 11:01:21 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 01-Dec-26 18:09, Muchamad Coirul Anwar wrote:
> > On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:  
> >>
> >> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:  
> >> >  create mode 100644 drivers/iio/position/as5600.rs
> >> >  create mode 100644 rust/kernel/iio.rs  
> >>
> >> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> >> Would be good for you to get Cc'd on Rust related stuff for IIO.  
> > 
> > Hi Joshua,
> > 
> > That sounds interesting, and I am available to maintain the Rust IIO
> > abstractions and the AS5600 driver, though I am not sure where to add
> > them in MAINTAINERS.
> > 
> > What do the other IIO maintainers think? Maybe they could give some
> > guidance on whether these entries should go under the existing IIO entry
> > or a separate [RUST] section, and whether I should list myself as M: or
> > R:.  
> 
> For the bindings and Rust drivers I'd do something like (only a suggestion):
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..9f4f09dff554 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12983,6 +12983,12 @@ S:     Maintained
>  F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
>  F:     drivers/iio/multiplexer/iio-mux.c
> 
> +IIO RUST SUPPORT
> +M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> +S:     Maintained
> +F:     drivers/iio/*/*.rs
> +F:     rust/kernel/iio.rs
> +
>  IIO SCMI BASED DRIVER
>  M:     Jyoti Bhayana <jbhayana@google.com>
>  L:     linux-iio@vger.kernel.org
> @@ -13007,6 +13013,7 @@ F:      drivers/iio/
>  F:     drivers/staging/iio/
>  F:     include/dt-bindings/iio/
>  F:     include/linux/iio/
> +F:     rust/kernel/iio.rs
>  F:     tools/iio/
> 
> Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!
> 
The suggested changes look good to me.

Jonathan


