Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463369;
	b=g7bOtIRdbUPc88OVUL7Nh0eMMvsAeolYeY/rY4/O8j/odZl+aIcCXDfLX1gtPVHa9vXA
	 ayH9BpZhM41hMYBAJHFUwTSkvqpRLF1ueejYMDIY3Kq43hteKrb0ODaQWbQJraaB5toc/
	 vUQUBd5rWpC654efq2llzD6Hlk4CVFM2y0lAuFqRZPY6KbkwysrXGwhSo+lwQvnmLIwKV
	 HQ0fm+4bT0Bqbe7Mn25zKRq57BNJAJa5hXVIlpyMq3YmrjDhnvbjeb01/yGhyAkD4onso
	 LXKMsPbm4spnR+nNJQyfuxpXJGXa1hURhaBvqwvk5Xzou23Xka/Mov/mJA1LXE8jdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSuANU1ymlSbdE6mXswBusxiAHiII6nuRY6JuMa2bvI=;
	b=z246iKNyVfRYvUlwri3rNK5VpTSluvP6cChDqvLU08SgRpnywigRirW/hZzoX7K18vaG
	 xsnp8KulDcZG4vmB3tYpT1PEAbcrdl8xlQdT+YG7FwODbpZxP4fqhs3paIHJcdMXNxnPo
	 fWfQVS2K9weEoCvGRWh3Ab8kBrZo0hj2ZIwbRZVtehTjbmkiQoXoE8Lyqga7rdlqV+Fod
	 y76DfzWzJhpW4pARjqYN90iSbJZP2I0ByzZ/dCyIjgy6/B4eDdQ5tBpK98WUhGyvEwTlZ
	 An5jVjsa6FX+srMr70DNFbyeTTTg9qLBG3+K4Hw54PqaZh3O2tYsA+esrL/YXDH8Wng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/pgo+Yf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721C5606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 13:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/pgo+Yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45FCC1F000D9;
	Mon, 28 Dec 2026 13:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463369;
	bh=XSuANU1ymlSbdE6mXswBusxiAHiII6nuRY6JuMa2bvI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d/pgo+Yfc2a3giDZHWAnWRy6eDfdDM2ks1uLmrlicwQCJ/UK1TaBB3SHx+FmPlzS0
	 Qi3D86U2naQ2bESYnmKCpGnlnXPvXsru/kw3/DjIhVMMRHaqwEt1K76BCy6MnNR6/f
	 kdvB1NvbGIJ1NEUwwhOjOkdfpup9hXddcJCr6G5E6+m8FHVjNarll+Pw6nA+IJEP+5
	 UNqwsj1giJ/g1BZZEt0Cqy7PpVNGCV2cQ6UsO2rKhZRYqjjqhrdviriIzrHp0Iqn8Q
	 j/xBlczKbL6HtPdgEHv79wypvFKGUwX3AECaq2KGvfHFs1aA4jbzP8CUWpZ7Nysc+H
	 f4udfgveNPWQA==
Date: Mon, 28 Dec 2026 13:09:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org,
 linux@analog.com, David Lechner <dlechner@baylibre.com>, Andy Shevchenko
 <andy@kernel.org>, Lothar Rubusch <l.rubusch@gmail.com>
Subject: Re: [PATCH] iio: accel: adxl345: Clamp the inactivity period to 255
 seconds
Message-ID: <20261228130920.188ce3e3@jic23-hlaptop>
In-Reply-To: <20261226222721.51276-1-istiaqmahbub84@gmail.com>
References: <20261226222721.51276-1-istiaqmahbub84@gmail.com>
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

On Sat, 26 Dec 2026 23:27:21 +0100
"Md. Istiaq" <istiaqmahbub84@gmail.com> wrote:

> The TIME_INACT register holds an 8-bit count in seconds. When support
> for sub-second periods was added, the whole-second path lost its upper
> limit. Writing 300 seconds now sends 44 to the device while the cached
> period exposed through sysfs still reads back as 300 seconds. A request
> for 256 seconds writes zero. With this value the driver silently
> ignores a subsequent request to enable inactivity detection.
> 
> Restore the previous limit before passing the period to the inactivity
> setter so that both the register and the cached value use the same
> number of seconds. Leave the default and free-fall paths unchanged.

This is missing one detail I'd like to see: 
Why clamping rather than rejecting out of range values?
Given for other out of range values (such as negatives) the function returns
-EINVAL it seems a bit inconsistent to just clamp this one.  Was there perhaps
some history driving the decision?


> 
> Fixes: f6f22950d925 ("iio: accel: adxl345: extend inactivity time for less than 1s")
> Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
> ---
> Built with W=1 and tested in ARM64 QEMU with a mock I2C adapter for
> ADXL345 and ADXL375. Each oversized period started at one second and
> caused one TIME_INACT write of 0xff, with sysfs reporting 255 seconds.
> After a 256-second request, enabling inactivity now sets INT_ENABLE
> bit 3. No physical hardware was tested.
> 
>  drivers/iio/accel/adxl345_core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
> index 6c9080d88..88d77b0dc 100644
> --- a/drivers/iio/accel/adxl345_core.c
> +++ b/drivers/iio/accel/adxl345_core.c
> @@ -447,7 +447,7 @@ static int adxl345_set_inact_time(struct adxl345_state *st, u32 val_int,
>  {
>  	if (val_int > 0) {
>  		/* Time >= 1s, inactivity */
> -		return adxl345_set_inactivity_time(st, val_int);
> +		return adxl345_set_inactivity_time(st, min(val_int, U8_MAX));
>  	} else if (val_int == 0) {
>  		if (val_fract > 0) {
>  			/* Time < 1s, free-fall */
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

