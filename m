Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780489;
	b=ZR5O3arzQuYfCObRxBmLvTk62mUpSK6F++VlIHd/qGUdwxu5zU3pDP2ozXGoykkhu6ik
	 6VxlU7tGXuQbxnX0kAgbGXEcH2dbjythAkddrKHycyNkA9khZifB0EQxnJ3wtf/Cy64tp
	 C8odVtqu76bA7pVsDhN8yXg+tbF7uUSk+ntobS69p8Y/c1Hby5MZir8yaE18TeXswEaEw
	 YM8mnfJp2NaKjKJm8Sh/Oa1YO4AJ2BltaKBqgv6JN82e7E+owMHgwjfiW1WC0el8P45B+
	 TSq1tHG6axfpU6WNt3BTBBMeavNYCRRfAYgHzidwFQ5q/OTtid8EBnssrpmQJh2cBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Wq06+5VFAtcf2IL+I2uut2b+Lt4pfpbsrDt6Z9SyLLg=;
	b=MVMm6jVliZDQOjinkaK6Tq4YFRhANYuOkwiSVOtwh8o/DbzMuF9nfBoTchHMfHenSzIA
	 SA7mpPU6kqXtHYm3mlsJUcGwINGsskrX1kiGibv7aigq6fwLXgqbbbnNslXXCy1zttJXB
	 AwOvnzhIriPhvfKUkZbXbVB8cFVqdLSSHEJgUvD8/YA8jZc9lkdUzDQXXbl7QpKDiKe3o
	 gyBE5J3SvXa44+t7b+blCP519p8GaAeDZ58NLXBN9s8TH65Qm8SNCUPZnMfI4Ob1tiBev
	 PDDbJMosrt98BGY3ieJm9UmRWbSpCxCQIS+Pdf+b4NdvtxQNnX4DiDCK1W7hsXeYFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrEilrfo;
	arc=none smtp.remote-ip=91.218.175.229
Received: from mta0.migadu.com (out-229.mta0.migadu.com [91.218.175.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D59606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 15:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrEilrfo
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wyMQaVgG9iaPsS/FVrw/y6gbBsrp6oStF4QZi7rPKT4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797780485; v=1; x=1798385285;
 b=VrEilrfoRaPRl/ISQUV7wrs3Fh+bIkh7zbUVXvf01oqFEEl+ReHrTJ0Ev3MxdnYWT8kJXpIk
 1iz3Xidua28ECTuVtq0almWJWpDE+S9XVc85OTxyvb1kRln3Zt3OBlPqIldrqYt4ZQdfv6paV3u
 1AfOzaWvyenCxvD5xJCHl9ME=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b304960e7615ce5a;
	Sun, 20 Dec 2026 15:28:04 +0000
X-Mizu-Trace-ID: b304960e7615ce5a
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] iio: light: veml6030: Mark ALS_INT volatile and
 precious
From: Siratul Islam <siratul.islam@linux.dev>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>
Cc: Javier Carrasco <javier.carrasco.cruz@gmail.com>, 
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rishi Gupta <gupt21@gmail.com>
In-Reply-To: <20261220111542.13918-1-istiaqmahbub84@gmail.com>
References: <20261220111542.13918-1-istiaqmahbub84@gmail.com>
Date: Sun, 20 Dec 2026 21:27:57 +0600
Message-Id: <179778047719.1837.8498604887221919514.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797780482; l=962;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=wyMQaVgG9iaPsS/FVrw/y6gbBsrp6oStF4QZi7rPKT4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QAdeZoy17VhOJ8iBNpnQYIELIMvpN5IkScYAZvRNBfQrNoZvLWt7cmP3azVvIOtVRjcmVmS6Kjj
 Cba5NTJDxMgU=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The driver reads VEML6030_REG_ALS_INT during initialization. Since the
> volatile range ends at VEML6030_REG_WH_DATA, regmap caches that first
> read. The interrupt handler then sees the same flags on every interrupt
> and can miss threshold crossings or report stale events.
> 
> Extend the volatile range through VEML6030_REG_ALS_INT so the handler
> reads the current flags from the device. Reading this register clears
> the flags, so mark it precious as well to keep a regmap debugfs dump
> from consuming a pending event before the handler runs.
> 
> Fixes: 46e288675404 ("iio: light: veml6030: extend regmap to support caching")
> Cc: stable@vger.kernel.org
> Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
I was wondering if this should be a series instead of a single patch.
The precious table could be a patch on its own. 

Regardless, LGTM.

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

