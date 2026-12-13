Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121719;
	b=NNneJjIx1s4g/KgG5PDJP5eX0OxKG7ld+dwB0JyV8HdeBxzRokQ4IfnPFckzslovK2Zm
	 Lo5GLWrcgmkoL8N0okQYCEw0XfJ4mNkifGWNW1Z6VcFNIJT+ea5pBCbCA7SemcUkTGXgv
	 Dvi3HaX7tSSXFLiBjMW5nMjwVYsfPfdUezXd+Te55lKmzNYUcisGl/BQvVkqm9Q/6MUmW
	 TuMMBwrtfjKqUJOFJ1Ky/uwN2GHlyZePBjtbD90rmwRUdZFv6c7jiAAxMhFff9JER6dI9
	 e48IRdko9hTXr1GmH3k4NC3JPZg0yviDLbfCeMcKQuGlXF060zCZ2Mv8nyolx94/rgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121719;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WYTYZ5wbso2q/P3+fk0Dq2gU8RlCed9uL4GhBgRfz3M=;
	b=JD4Cb0CKjjmJRQ6tu3bWsQ+Y1PnCgbYyRu60LL95a3U6NUixgKclPE5VR72ycZoEnS17
	 wtES1ZeAMMuelcCcIri9IZF+HGWqYu3oW/mkZoPZxqzvVEsQqvZKwMWwbQe7eXeG4Qwnh
	 TQp+C4EiyZLfWSBC6icyK/qkhlapGWivPYiBLIB4UEkMVpeCQzd1DhpuUJXJLdm2cF9NU
	 EAsOoD09x2tBN25cTPjD5GV/TYewGBNx8CfX3O+kCDmquguGCcBmH8oR2QGnmCp8d9GcE
	 nWXrpXnLn9VmDV6ezyvTFENPut4OrgdNmSpIrSBmOXZA/NCizqKbFCAn1LE4A84/MEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFz+BEHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008F5606A31A;
	Sun, 13 Dec 2026 00:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFz+BEHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502B91F00936;
	Sun, 13 Dec 2026 00:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121718;
	bh=WYTYZ5wbso2q/P3+fk0Dq2gU8RlCed9uL4GhBgRfz3M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PFz+BEHNDgv7jkKcq0czIVbV084Lc+N2wSluC8bdqZ6Hd6vB7pgh48dWyzX9+j6nD
	 Vqeu30EWw1DD/ka2la7RQkr5/wZy4JEl068Ynsu7toqXePjkJdq9Eob5xeW13SZQuK
	 P4I/AHnTYAo9BSlqXuc8ITEyMksEK4Ad1CBnV1OZ4xHNVk8uIvdhSllSDtCPjy1Vo5
	 fKv2vRZRTD2kx7veRzQoR+uyCHB9sNUOsZmg2iS8vp4PVaTuSA/CY0m2+CmMzZsB9h
	 QB2R8FDmmFPkpguYb/r1elQCRF/Wd+LmeaLRekFKluYKA66fH4xy4VDt6n1u66lBk7
	 3JhHGz0XEZ/VQ==
Date: Sun, 13 Dec 2026 00:28:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nikhil Gautam <nikhilgtr@gmail.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 andriy.shevchenko@intel.com
Subject: Re: [PATCH v6] iio: chemical: ccs811: Make sampling frequency
 configurable
Message-ID: <20261213002834.49e38014@jic23-hlaptop>
In-Reply-To: <20261211145031.6897-1-nikhilgtr@gmail.com>
References: <20261211145031.6897-1-nikhilgtr@gmail.com>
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

On Fri, 11 Dec 2026 20:20:31 +0530
Nikhil Gautam <nikhilgtr@gmail.com> wrote:

> Allow userspace to configure the CCS811 IAQ measurement rate through
> the IIO sampling_frequency attribute.
> 
> Support the three IAQ measurement modes with sampling frequencies of
> 1 Hz, 0.1 Hz, and approximately 0.016667 Hz, corresponding to
> measurement intervals of 1, 10, and 60 seconds.
> 
> Preserve unrelated bits in the MEAS_MODE register when updating the
> drive mode, and cache the selected mode after a successful register
> write. Expose the supported frequencies through
> sampling_frequency_available.
Sashiko correctly calls out that this doesn't match what the patch is
doing as it is using shared_by_type
https://sashiko.dev/#/patchset/20261211145031.6897-1-nikhilgtr%40gmail.com

Update the description and perhaps a brief note on why that choice.

The comment about racing and lack of validate_device for the trigger
(which would squash that race) sounds plausible but I haven't looked
closely

Finally the timeout also seems plausible.

I didn't spot any of this whilst reading through and it otherwise
looks good to me. If any of those sashiko comments are wrong
just reply to this thread to say so.

Thanks,

Jonathan

> 
> Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
