Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810175;
	b=zJgfqDSyfvAcX2pKGs9wbRQPnIByslHnVMGQC9R2RAFQ2aLnI8WJYccdgspx5wjHiWcZ
	 g73fpBaBP8LIGJHuVJqZ4Ub6w+yxLQoCyef1a5LNrBy6qwOa7u7oy6TW47tyVZI4HpsLj
	 qqfP3T3m1hih+hHcPoOJaqK6HhnNUzlTBgZoYqbYEQJQCB9ekrEIHp4jpPabAH8g+e/Sj
	 ky5aoQI8MDDzpF3MRHLxbfqc3Ps+N6sX2XL4uFhT3d5N6UGIisdfJ1z1EHhjpp6j4rnn3
	 QPiDyCoSfqr+714q7qvuQ9oAmGUg5BA1QGKwNCl+vSRP3Hoq+i8z+hxk3Fpw2ybdrYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810175;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pB9AzaLfuDZMPaS3iIXyN2GHoNOQKy2lGfVF4g/ED+M=;
	b=w6bT505WZao9crh970bOJtd8tpyGpR0CixAAso0ani/ygf35aJaABs+L85nxsFW77FuO
	 ljmoxuV7EpPd/GNdkQiFksS4kbZULFa+EeOvql2Gyd8zpvzS7lqqE3OFdeAu2Ij2dYmbh
	 M4RBZVO8SmHLBDHGnqeUKaljoylK+rqvGeIXeyjpTV3CTdNJZSAGUUMKrt+d8nNLrpd+c
	 mXjSPkgK56msWnZNucGViq+Un86FtvX4zwfQQQ+b0T7jYASckXrweqMXEsUM3HH4OqFD/
	 Rid17LYV/lCUeWLZdKx21gw9tb1ASq8gQY+mSouK2GmxwR/+fro/6cs1b0UQIYaTR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sEXaogzI;
	arc=none smtp.remote-ip=91.218.175.223
Received: from mta0.migadu.com (out-223.mta0.migadu.com [91.218.175.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4B6606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 09:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sEXaogzI
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gobVnyvVgB5fbb8Gb7Q3Ahw0K483HlhS1v+2reqCmC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796810172; v=1; x=1797414972;
 b=sEXaogzICWsY9rIMLoUzRGUjCMzjdbg5pRpf+fRg/r3CQRsRuZltCnE2bXU+slx3l/PXs82i
 XhNH766KVqzWNP70ehyF1RdNa6DmLZKkYELvhgHYrzCe0QYt8UcXaaVoalWrDgJ/Sv45JHczf/3
 U2ZJkznKfIQR2NMnQ2Gleblg=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d386d303fb19d5ed;
	Wed, 09 Dec 2026 09:56:12 +0000
X-Mizu-Trace-ID: d386d303fb19d5ed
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] iio: inkern: check info in iio_read_channel_label()
From: Siratul Islam <siratul.islam@linux.dev>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Sean Anderson <sean.anderson@linux.dev>, 
 linux-iio@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
References: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
Date: Wed, 09 Dec 2026 15:55:59 +0600
Message-Id: <179681015952.17864.17643754303899864943.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796810166; l=1525;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=gobVnyvVgB5fbb8Gb7Q3Ahw0K483HlhS1v+2reqCmC8=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QFbu1pPgSXZjiAvng6pANRsNEt0MxdsBnqNpZHjCZQWR5YzaQDVsmOQROHLVP/Blx/AD2/ObPvN
 Qqf/Y0NP+swk=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> When a provider is unbound while a consumer driver such as iio-hwmon
> still holds an iio_channel, a subsequent label read through
> iio_read_channel_label() triggers a NULL pointer dereference:
> 
>     Unable to handle kernel NULL pointer dereference at virtual address
>     0000000000000030
>     pc : do_iio_read_channel_label+0x18/0x70
>     lr : iio_read_channel_label+0x2c/0x60
>     Call trace:
>      do_iio_read_channel_label+0x18/0x70 (P)
>      iio_read_channel_label+0x2c/0x60
>      iio_hwmon_read_label+0x30/0x48 [iio_hwmon]
>      dev_attr_show+0x28/0x80
>      sysfs_kf_seq_show+0x90/0x128
>      kernfs_seq_show+0x4c/0x68
>      seq_read_iter+0x10c/0x490
>      kernfs_fop_read_iter+0x40/0x60
>      new_sync_read+0xa8/0x1a0
>      vfs_read+0x1b0/0x208
> 
> iio_device_unregister() sets indio_dev->info to NULL under
> info_exist_lock, but iio_read_channel_label() passes chan->indio_dev
> directly to do_iio_read_channel_label(), which dereferences
> indio_dev->info without checking whether the IIO device is still
> registered.
> 
> Lock info_exist_lock and return -ENODEV when indio_dev->info is NULL,
> as iio_read_channel_raw() and the other consumer helpers that call
> into the provider's iio_info callbacks do.
> 
> Fixes: 0214b27fc949 ("iio: Add iio_read_channel_label to inkern API")
> Cc: stable@vger.kernel.org
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
>

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

