Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895292;
	b=zHKsA0C/HZc7yv0dF9WQVR/omXAL8XWK5cwvNGU6yMx8y/DdNchdQANp5dM4HJbq3vZz
	 cjLXKvnRjfgglEHCLnppUuYQ1y7zYJb6VtCkXV/jk2SXmKSG2j6RwucV5pBg94LzvFE3W
	 KCtYIXNVFPknoPc4FCJwI091Q3Rt+phrm9kCZ36ditGNooYLIIHCw8AE3+22imffhEzdP
	 gHqWelegZtZo/Y+9FwgFIOAVOCyT0UE8mm7eBUJpeFSb3g0uUUx2smDitd4h6WZ54gQyN
	 nW6Qd3O9UKgEQ5EQjQ6aMclxENu+sQzbdWA/WeftO5iYU5OU/EYtzeLQ7TYfmrxf4Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895292;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g4hkj6sRF2QTN0qLEFQHLsamYECY/W2g59fmDSY+X8U=;
	b=e5chsg/EEkWaQhonNkVHTKqKmF2you9SR51t1z+f7oKvB1xpcYhmqIdoLHu2/IMqnt1T
	 vtnDqmbfRAHNQ28kK14YTwQFJZxi4E211r02QtUuuS1Hd1BcqygCW/AVToNDisMxhZ8Ff
	 oZ3JasLFXVWdSkNziua4lgJ9l1oKiQgC7h3MZPcx1tJQewnEWql/Xlqeaw6M2tSAiM6YK
	 dd0+JdDxpGDzMdG8pNAjr5oO9L5ejQPqomFIlBbOfAA4U2N9tzc5yQj9XqlEA59+uyYjr
	 HbOFSBRr7KIccQqtX8nB3hdvjpE6O7zxvLuxeCIffocUTLUwM+1kme6dOxZK6t1QiuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nm1ebIH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF4C606A31C
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 19:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nm1ebIH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACDA31F00897;
	Sat, 28 Nov 2026 19:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795895292;
	bh=g4hkj6sRF2QTN0qLEFQHLsamYECY/W2g59fmDSY+X8U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nm1ebIH5S05oKYfWJHcMgqMYybDhb52QeNmFKAsnPSp59agCj7K/Erxxa0uztxYEd
	 UIOgMjbU/6ViSSeW5xnhFBNfUQOAJ+wzdwbjARNB0ZZgz/01ULBCeV92dkpdnWMTGd
	 k4FHPovsHpPNS6Hf9AHKqPv/+SAES/+W95AjRcJ82V3d+qpuoaliQrS/BPY2ImFx7+
	 5rWwaMJjl9NcNwiULxBa9WyjGG3Eki40SLBt6Q+tVHygOvKG1gYg0cME0AzCo0ZDuN
	 poA0wRNzEDl2/MWqvrR1rpw4y1qtKZvflbtji1cKfeF8ryiirv9hkffNYIfbfApg3v
	 3kpS473Ux6dNg==
Date: Sat, 28 Nov 2026 19:48:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: liu haojie <2669793217@qq.com>
Cc: kapoorarnav43@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: buffer: use cached timestamp offset in demux
Message-ID: <20261128194806.2b855909@jic23-hlaptop>
In-Reply-To: <tencent_945BB9A3F886BF4E33511C90AD6F89C40809@qq.com>
References: <20261124163456.76469-1-kapoorarnav43@gmail.com>
	<tencent_945BB9A3F886BF4E33511C90AD6F89C40809@qq.com>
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

On Wed, 25 Nov 2026 17:16:52 +0800
liu haojie <2669793217@qq.com> wrote:

> When a buffer requests a timestamp, the demux source cursor only
> accounts for channels copied to that buffer. It can therefore point at
> trailing active channel data instead of the source timestamp.
> 
> The IIO core already computes the timestamp offset for the active scan
> mask and caches it in scan_timestamp_offset. Use that offset for the demux
> source location, while keeping the destination offset aligned to the
> selected buffer layout.
> 
> Reproduced on STM32MP157 with the icm20608_iio SPI IIO
> accelerometer/gyro driver. With only X acceleration and the timestamp
> selected, the source timestamp belongs at offset 16, while the old demux
> read from offset 8. An equivalent downstream 5.4.31 fix was tested across
> 126 channel and timestamp configurations on hardware.
> 
> Fixes: 5ada4ea9be16 ("staging:iio: add demux optionally to path from device to buffer")
> Signed-off-by: liu haojie <2669793217@qq.com>

Gah. That function has been a fount of bugs for years.
This indeed looks like yet another one.  These days we would have
wrapped it in LLM generated tests rather than the clearly inadequate set
I hit it with at the time.

Applied to the fixes-togreg branch of iio.git.
Given it's a fairly critical corner, if anyone else has time to looks
and add to Arnav and my eyes on this one it would be welcome

Thanks,

Jonathan


> ---
>  drivers/iio/industrialio-buffer.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/industrialio-buffer.c b/drivers/iio/industrialio-buffer.c
> index 42941018..6727f43b 100644
> --- a/drivers/iio/industrialio-buffer.c
> +++ b/drivers/iio/industrialio-buffer.c
> @@ -1115,7 +1115,7 @@ static int iio_buffer_update_demux(struct iio_dev *indio_dev,
>  
>  		length = ret;
>  		out_loc = roundup(out_loc, length);
> -		in_loc = roundup(in_loc, length);
> +		in_loc = ACCESS_PRIVATE(indio_dev, scan_timestamp_offset);
>  		ret = iio_buffer_add_demux(buffer, &p, in_loc, out_loc, length);
>  		if (ret)
>  			goto error_clear_mux_table;

