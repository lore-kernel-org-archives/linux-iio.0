Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590545;
	b=uBzXgfWFX2zStWDcck1XnFAWZn2ojitiwwcEYuOWJ3S60mH8v0WMreJu98DtfuajEjkt
	 GFhN3BYB+uPGNlWatmXscSO2Ug4+qunzFlxJ11HHZUiemFhdhxIvbx7+X+WyvAOfgzLCd
	 NN+KDycIiWza0s4/W+k0KmNDCy8sU4xBLXplWPXKi1VlprIidnfy80nbyyqtqBYbcgLIw
	 5j2b7u/pTO7GcVtpmVR7CWh6DeIAZFUn/bd3qb5KN8xqcl8fDWerP/gAf7/5G9IhqY6q9
	 yUYNM5MScy8jKN5q5b2/fmtcal/GpZt3UA7Sdw+gKndhpmP9kyGctOt/tZx8Ez3O+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590545;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jkU9OLYVtIDVb+vmUuhS2F5SGNsG34w7RcLKc6Xh53A=;
	b=WB5jdYDATJqp3+IDYhmzLKqcz2GpizZKTntWF2Yz2qf2Oo6vYtlJpKrgowgDw7NfgtuV
	 C5/M/ZCtYm6mHnLClIlMAcCnBWDR/JY9wxOSTRAOwMRcUR6BimGQ3BiPnLmNKoxlO6QGp
	 WTsmD7f7a1e9cr8k0Wps6F18cJRbstmfy4bn75P0F4fw8YDxQ1C0fO2sW7tfOjhC7S/jr
	 rLW6yc/+MLVw4LWdgdqZOn3RwiseNTj51ub4t77wliI8DWrt4fz7ErrVtqPx9hc7bPMHI
	 5Z3AkMJcAC7m0LWijqzZJQhrlnDpxGvOhD6aAh1vdjBt1/9UDv6LHGkbPy69FQCeDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A3NX51G7;
	arc=none smtp.remote-ip=91.218.175.227
Received: from mta0.migadu.com (out-227.mta0.migadu.com [91.218.175.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D01D606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 10:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D01D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A3NX51G7
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=p/I6fw6F6EwM8Bz9kdNmPGJKMgMotuCbGW0dTJFGaZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797590542; v=1; x=1798195342;
 b=A3NX51G7ECyEGPZ3aaqVVTllmNLBO8BVc71Z8om7Zde/vEP1gyStWxZofirhLiB8m+/lykUz
 hrWENajh2YzieZmenxrN7f+BruZi4Vkb5dDR66JyR918LqzZ7rmc3SmENCBcXLxk9fgsPmEkH46
 u89KsE1nCmoZ0JnzHE8Ub6FU=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3be3053104b22e2;
	Fri, 18 Dec 2026 10:42:21 +0000
X-Mizu-Trace-ID: e3be3053104b22e2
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
Subject: Re: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
From: Siratul Islam <siratul.islam@linux.dev>
To: Batu Ada Tutkun <batuadatutkun@gmail.com>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261218101759.13255-1-batuadatutkun@gmail.com>
References: <20261218101759.13255-1-batuadatutkun@gmail.com>
Date: Fri, 18 Dec 2026 16:42:15 +0600
Message-Id: <179759053565.2638.8522030336002814306.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797590538; l=542;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=p/I6fw6F6EwM8Bz9kdNmPGJKMgMotuCbGW0dTJFGaZ4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDMiVifcxflRF34qNlWM+HVWKflxfOPQfCssss/jf3LiQlbtqe0FEeSgwdsGKnZQQA9kWIG+uMi
 jgCqtaQBY5AQ=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On Fri, 18 Dec 2026 13:17:59 +0300, Batu Ada Tutkun <batuadatutkun@gmail.com> wrote:
> The inv_icm42600 driver uses devm_iio_kfifo_buffer_setup_ext()
> but does not select IIO_KFIFO_BUF in Kconfig. This results in
> an undefined reference when IIO_KFIFO_BUF is disabled, or built
> as a module while the driver is built-in.
> 
> Select IIO_KFIFO_BUF from the shared INV_ICM42600 symbol to
> satisfy the dependency for both I2C and SPI.
> 
> [...]

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

