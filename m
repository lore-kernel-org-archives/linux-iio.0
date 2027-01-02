Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900785;
	b=LTDs2qvGZdzh/+IgDnFhUrZ7YroEfZ3642md/7V5hPo4edlumOfoLpnT7NerMyL1a2rW
	 9yPTMGqwCi6Vpzqz7B7hx3ma6qWLEReGQH4TM3JmeF0emUYNri7DFDzhumwc1eFZrCTsx
	 zmsGOm/SnNPSWnVWmhMR6W9DWNUh91HQdRhIUtF8UGO0VfkWSTleQGalS4Wn3jmjpOsj+
	 y1+eJNJymBJc2DpmsZ0udg0UkgrIrCGa/++A37G7LdNFi/T7bnWxH0JDVDyo/mxm56gOz
	 cY5eRSSQewqoghxJ7UrQykM4qbwaW4oUX0PD+J09AmZYqJdtNdGOBV+nmGn5taiScVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pHaHQoBgMKSd1RCD2Me8B1sEgCI3adACT4k/4rtqrGY=;
	b=hc8qVdPFJt66hDyIM/G2npBv6tRGxr8PbGaBs9YqdAMSpDNB4mHnCeJDO3SPsilSiZRG
	 tLBLBoVeTP+WGMmTrCEdjOw0FKZ8ae9jPUBE/l6AW/8sgDxyabWDI0D1zNJbNnAu+dfMr
	 9ZgfsP9yE5Zy5MUkcOdxncEySRujSqysL2/bhNWOMdJt1AdXJeg10pm1TI1BtmTAqDATr
	 Okrz+M3t1hTZDhhttf5pBi65wM+Qc9zwO1eUc1Oj7+dAKYXd/pM9IgJ4Rpd0a7Tmds9uy
	 bpVtxJMSA2HY4xgqD+sCgl6HTvDASd/5FGBh2pXQl4zXuoO/Z8R0PWXQIyahz4G7u/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsKIxSoM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ECA606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsKIxSoM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713001F000C4;
	Sat,  2 Jan 2027 14:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900785;
	bh=pHaHQoBgMKSd1RCD2Me8B1sEgCI3adACT4k/4rtqrGY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SsKIxSoMvVCpGKOQ4ivE2KSnQrpjoHaUR7eLsyZVgXesv64qh9aMMxMC+VjVvag3V
	 qdNSczWbhvw76Y9efG6xbXYgeVkgEhjiJkZ0ScQvfUXPbTO5BN8G1BG2b4qtpedLod
	 cPdGzIzZc5U9g64qHZALDDwivgPq73rZI9+LDu4cOXI5Sa4PTEaQcsD0KzDfNX2BOV
	 nn4gxcweI82h4/6+ojxCWdE6+41wzcQ3t5qFeLc29Wl2ih4HY++p+cdis7bgi48HvB
	 ZeyjHYoD9tOKzZ1NtWQlsxsvyhcQ/J/02ZKzQiy8ZOWO34bYpjMJI+ADhe97VJQ2QD
	 PI3lkwJGLlNsA==
Date: Sat, 2 Jan 2027 14:39:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Carson White <carsonwhite060@gmail.com>, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
 digetx@gmail.com
Subject: Re: [PATCH] iio: light: al3010: Advertise the writable scale for
 the lowest range
Message-ID: <20270102143937.1fc8079e@jic23-hlaptop>
In-Reply-To: <4650208e-279e-42d3-9e5f-9debdf48ba23@ixit.cz>
References: <20270101141429.994-1-carsonwhite060@gmail.com>
	<4650208e-279e-42d3-9e5f-9debdf48ba23@ixit.cz>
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

On Fri, 1 Jan 2027 15:55:13 +0100
David Heidelberg <david@ixit.cz> wrote:

> On 01/01/2027 15:14, Carson White wrote:
> > The last entry of in_illuminance_scale_available is 0.018, but
> > the scale table used by the read and write callbacks contains
> > 0.0186. Writing the advertised value returns -EINVAL.
> > 
> > Make the list match the table. The gain settings and the scale
> > reported by the driver are unchanged.
> > 
> > Fixes: c36b5195ab70 ("iio: light: add Dyna-Image AL3010 driver")
> > Signed-off-by: Carson White <carsonwhite060@gmail.com>
> > ---
> > A local KUnit test in QEMU on x86_64 wrote each advertised scale
> > through the IIO attribute callbacks using a simulated regmap.
> > Three of four passed before the fix and all four passed afterwards.
> > The last entry selects 0x30 and reads back as 0.018600.
> > 
> > I cross-compiled the driver for ARM and arm64 and checked the sensor
> > nodes in the compiled Nexus 7 Grouper E1565 and PM269 device trees.
> > 
> > Coevon helped trace the driver callbacks. Codex assisted with the
> > analysis, changes, local tests and write-up. No hardware test.
> > 
> >   drivers/iio/light/al3010.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >   
> Reviewed-by: David Heidelberg <david@ixit.cz>

Applied to the fixes-togreg branch of iio.git.

If anyone has time, a good follow up would be to convert this to using
the read_avail callback so the read / write and available all use
the same numbers.  Looks like a really simple conversion as that able
is already in the right form!

Jonathan
