Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721022;
	b=uYEiNWO0jZoOkAgfZnpsdWIhxJ7OKvzjOm8hsOFxHox1BCMi8muZXxEbcrkrcZm1tfP2
	 0u+1GXRsCamkWYJsXGqBQ/meuDZw+uCcKkyuihWuhq29e1nFs6pxJ3zBM6Wbc1Z1r3K43
	 G4+q8aFqSaEw6ckLZg7uhLCOvgcxVgFZ0pvbLn0k1j4nxfs96B/HsYVw+08E1Iq223Qv9
	 leeZGjBBI0BV7eTXJ0h0lapvRklPIi8VWVe3TYSZ2boeK+g42vckTA/YcMrmccROxjMbx
	 6jQjV4v2kcjQV2v4DNCQzGkELgBV3TjDPcyQWztgn64tBkrdZ1X0K0VeGjNMIgLnfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721022;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lx6iPXkinI5z5zQjPZd/ktaoIYCTZqF0yd4ErepBMJM=;
	b=INl4LJO9fGpZcHnfQVWtd6o/w8aykoVDEt2hnQk8mWp/ubLROmB99VxH/VEw1SbU2nYI
	 IPjfJUf1c85zvBsq/wgU0u1t1THa0yElHH2mZV05cMx10oF25AVkh/zil+DGtI4q1Q+KK
	 MhXTDEz64HRCTrOKC1h0sFaq+ZhZEaBUwLQ9HWaBIVrSKvmFUkmXVhJYSrX2WrnY8sH7k
	 KC3UWqeQ6rSJ94YpQgJWTAqOdqiUvOq7fvf3m2p1APRrdS4E3RGX4rmFsIvRatdZcoJQ7
	 YAjbYV5xoEozTijf+J2tU1CXFkrsZ8AIaD7HlV33Hy9OEwImKBt1/GjM6jhu6NYaFNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxunusMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31778606A31F;
	Thu, 31 Dec 2026 12:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxunusMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B06081F000DA;
	Thu, 31 Dec 2026 12:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721022;
	bh=lx6iPXkinI5z5zQjPZd/ktaoIYCTZqF0yd4ErepBMJM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BxunusMBihZVRDX+5xH90PJecu0Aim2wQ5CuDmv+fN2BGgfDbh5dgHgJrkdreo2S5
	 9Qnyb/4Fc+kzwzBGUYNPJitfqxicKRYNAYIBJm7nW1Vv92hD9xlJZwlRgCXWSRnrtB
	 ZYW4WP7OrPITi0saP/wu+G0by/CKmrTF5oy/QEHHCU8xhC/A0l/AAsrZm5RV5b2czz
	 2x4RcdI5cV/+b6hz3F1op9WcE5XU7UcmKj+48AWU7n7YlwkcESNtXhOjMfZux5nKIk
	 dlK4zVu4Sd4+SbTo62c4j7l8KPN7skVo18hfEWLh250CBZt7DGNsS0mWcrFF8hJbbI
	 iWTckGTOHFH6Q==
Date: Thu, 31 Dec 2026 12:43:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Cc: karpacho8@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 linux-iio@vger.kernel.org, Danila Tikhonov <danila@mainlining.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: magnetometer: ak8975: Fix the scale of the
 AK09918
Message-ID: <20261231124333.0a804789@jic23-hlaptop>
In-Reply-To: <20261230-ak8975-ak09918-asa-v2-1-739287cae196@gmail.com>
References: <20261230-ak8975-ak09918-asa-v2-1-739287cae196@gmail.com>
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

On Wed, 30 Dec 2026 19:51:36 +0300
Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org> wrote:

> From: Karp Arabachyan <karpacho8@gmail.com>
> 
> The AK09918 is handled like the AK09912, so at probe the driver writes
> the AK09912's fuse ROM access mode (0x1f) to CNTL2 and reads the
> sensitivity adjustment values (ASA) from registers 0x60-0x62. The
> AK09918 datasheet lists neither that mode nor those registers: the
> chip has no fuse ROM, and its sensitivity is fixed at 0.15 uT/LSB. On
> a Samsung Galaxy A13 those registers read 0xff, so the reported scale
> is (255 + 128) / 256 = 1.5 times the true one.
> 
> Mark the AK09918 as having no fuse ROM, skip the fuse ROM access for
> it and use an ASA of 128, which means no adjustment. Setting power-down
> mode, so far a part of reading the fuse ROM, stays for all the chips.
> 
> Fixes: 89cf93bfb3be ("iio: magnetometer: ak8975: Add AK09118 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
Applied to the fixes-togreg branch of iio.git.

Thanks,

Jonathan
