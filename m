Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774907;
	b=eQXJn0OAYQ34X43dytea/HUJUZynSzfTBDZGpUeTAoNq7UEtOCMLk2KSk528qWc/rpB5
	 WpDC+r0+lF+jZ0Li6WK8Ugev6n1iA5Flp1xjTdjhOAYkmjX0JyakkYlOU0RwCuyWGujIb
	 vICpZt1604DNoCHJKYZXo/l+jatx2d40zmm1GKORDqX6e6TimhQTBpMM8p8+c0pBB3FZM
	 8LCwBbp20LNszkv4yaAX+HRcuwr+5ZHfoGY8XfciOpkwvDjs7n20VRSFIgQvqG33LhzhT
	 j+vYJEdRD41s6jGioWgfNxPd5gJZT5uQ1r1isp4Q8cQ3EFes2DbLAtHiDxinX6x+nQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4uQy4EFiT0p8aKp9gSWmp5cANIgNPsfntyGewXu9Wfg=;
	b=0U80maLE4n/QYjAm3K4KQE7Z3DGp8Y7L4SeF6APW1DVudCVNd7J+ukQD4tTjanP3tSUK
	 XQccPF1UC0Nt4g0kUjd/CF153KFR+bPYXuDFEn1029Gym822i6zD65DXXJ33hSFO4rTW1
	 00rZG2uYLjYn1T/eM8kk9E0sE36sTSSczUv0tpgt7v34ouf4xviRJHJuNgrPXtQ+Pj9MF
	 QxuIJVj/cQ9IOJ1WIHIyXPhxxAB7/BuYsX5P1fEkpqIrPvcm6uvcCkElYVbtFkTLP/PUU
	 9f0jFeeir70gPKla6WRJOFhziuNnNi85Ukar+m/8dY8q4zTGdmVzKb+NUp/Di3IQLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNR9Qw5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CE0606A31A;
	Sun, 20 Dec 2026 13:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNR9Qw5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB8B1F000D9;
	Sun, 20 Dec 2026 13:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774907;
	bh=4uQy4EFiT0p8aKp9gSWmp5cANIgNPsfntyGewXu9Wfg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hNR9Qw5GtejhQH8OQP8Bdr5iAzUQkCP27MyvBm/6b1f2d1m6ZTw0Kh8xYIhOZP+AS
	 767GYahlq7624IHPBcjmcGDvU22pu75lQUAWtW66jYAeohdHq6ofDVTZ5B6Lnla4z/
	 xBAwqWhoDVAFeru4+9fx3fMTFmBV+P0FLV9DpFuv9/6L3FTEVl3iD3rADu69lGbOXR
	 EenOmli+FUwZ1ji1F9m6qwKZXvqYf00PAirX7E4gojyaK3wrhnWda24UaYvwxNrdzh
	 JeYFSUSsozoHrhqiSvD8XZ5FpzFjGikGI5j/USYPHL75n1Pp7HN2MVvm3SFytnop/m
	 P+C9lir08SU9g==
Date: Sun, 20 Dec 2026 13:54:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, David Lechner <dlechner@baylibre.com>, Eddie
 James <eajames@linux.ibm.com>, Joel Stanley <joel@jms.id.au>, Jonathan
 Corbet <corbet@lwn.net>, Lucas Stankus <lucas.p.stankus@gmail.com>, Marcelo
 Schmitt <marcelo.schmitt@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux@analog.com, linux-doc@vger.kernel.org, linux-iio@vger.kernel.org,
 crofts@kernel.org
Subject: Re: [PATCH v6 0/8] iio: debugfs register access through regmap in
 the core
Message-ID: <20261220135456.03c36f8e@jic23-hlaptop>
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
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

On Sun, 20 Dec 2026 02:00:47 +0200
Rupesh Majhi <zoone.rupert@gmail.com> wrote:

> More than 25 IIO drivers implement .debugfs_reg_access() with only a
> regmap_read() or regmap_write() on the regmap of the parent device.
> Patch 2 adds a core helper for that, patches 3 to 6 use it in four
> drivers and patch 8 adds register access to dps310 with it. The other
> drivers can follow in batches. Callbacks that take a lock or claim
> direct mode around the access are left alone.
> 
> Patch 1 moves the kernel-doc of iio_get_debugfs_dentry() to the C file,
> as asked on v3. Patch 7 is new: Sashiko found on v4 that two dps310
> registers are read from the regmap cache, which shows in debugfs.
> 
> Patches 7 and 8 are tested on a DPS310 on a BeagleBone Black. I don't
> have the other parts, so adxl313, adxl372, bma220 and ina226 were run
> on i2c-stub under QEMU: direct_reg_access gives the same results before
> and after.
> 
> Based on iio togreg.
Applied to the testing branch of iio.git.

Usual stuff applies at this point in a cycle. I'll be rebasing that on rc1
once available.  Until then it'll not be included in linux-next

thanks

Jonathan

> 
> v6:
> - 1: Return section says "or an error pointer if it could not be
>   created" rather than "if debugfs is not available" (Andy)
> - 7: add the Fixes tag for the driver that introduced the volatile list
>   (Jonathan)
> 
> v5: https://lore.kernel.org/linux-iio/20261212095408.134360-1-zoone.rupert@gmail.com/
> - 1: add the Return section (Andy, Jonathan)
> - new patch 7: dps310 FIFO_STS and RESET volatile (Jonathan)
> - Reviewed-by from Andy on 1 and 2
> 
> v4: https://lore.kernel.org/linux-iio/20261206100326.45569-1-zoone.rupert@gmail.com/
> - new patch 1: kernel-doc of iio_get_debugfs_dentry() moves to
>   industrialio-debugfs.c (Andy, Jonathan)
> - 2: no change to that kernel-doc any more
> - 2: regmap lookup split from the declaration (Andy)
> 
> v3: https://lore.kernel.org/linux-iio/20261204181105.150419-1-zoone.rupert@gmail.com/
> - rename to iio_access_debugfs_regmap_reg() (Andy)
> - 1: kernel-doc of iio_get_debugfs_dentry() moves inside the #if (Andy)
> - Reviewed-by from Andy on 2 to 6
> 
> v2: https://lore.kernel.org/linux-iio/20261128184025.87548-1-zoone.rupert@gmail.com/
> - 1: the helper moves to industrialio-debugfs.c and is NULL without
>   CONFIG_DEBUG_FS (Andy)
> - Reviewed-by from Nuno on all, Tested-by from Petre on 4
> 
> v1: https://lore.kernel.org/linux-iio/20261124065016.185124-1-zoone.rupert@gmail.com/
> 
> Cc: crofts@kernel.org
> 
> Rupesh Majhi (8):
>   iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
>   iio: core: add iio_access_debugfs_regmap_reg()
>   iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
>   iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
>   iio: accel: bma220: use iio_access_debugfs_regmap_reg()
>   iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
>   iio: pressure: dps310: mark FIFO_STS and RESET volatile
>   iio: pressure: dps310: add debugfs register access
> 
>  Documentation/driver-api/iio/core.rst |  2 ++
>  drivers/iio/accel/adxl313_core.c      | 12 +--------
>  drivers/iio/accel/adxl372.c           | 15 +----------
>  drivers/iio/accel/bma220_core.c       | 12 +--------
>  drivers/iio/adc/ina2xx-adc.c          | 15 ++---------
>  drivers/iio/industrialio-debugfs.c    | 37 +++++++++++++++++++++++++++
>  drivers/iio/pressure/dps310.c         |  4 +++
>  include/linux/iio/iio.h               |  8 +++---
>  8 files changed, 52 insertions(+), 53 deletions(-)
> 
> 
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9

