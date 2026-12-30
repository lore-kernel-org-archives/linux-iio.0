Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639174;
	b=Ik/jt09pJFWUA2uCpBev5ku/gkVmxcoTIShj7XfDX9pnyJyyCK9DEl64nQnfkmcBrfUD
	 F4ygRViGj1GnegxVUmVUfSRjZmd3DOwpw5ud2wFLasfmN2riunjNvEaWIG50WeOb5l92A
	 LEGU7bkL+NAU8o0wmIgWU7adZ0WK02wUM2Xgf5MRtwwbTeso3sBy7T5/dZWgo5/r6MCnZ
	 +qJbUT4d5i4H3j9A/8o/qIm1czzEXcPvhPCDeFSawmjrQcK47dOBsMwQI9pVZC9+9ciAY
	 N2bIfVA43PK09H+VgiSwzXy/gkb8nqvE5OErKhXvuaJizaalsEbFQ4NRLKgyX1clRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I41t+2AGXmDiynJsVTa2cJ1sKPideBDc9oLTcm78r60=;
	b=S+86XSFUXlq2Tkd4CqRdZgCokWlYrMIBsQGyCVGFdxt++lMi+raPXXf1dYj1F5pjzJeq
	 TXYvE+qi/fyN0vwfjSc0Vws36Gqj4cJOKngpML9f4D72GRZsTfVisu/KfZu8iqV02SFiZ
	 Cyas7KlI7upU4N8bFWu2DliybCgcmJFfn0HMBOEYs/a4Qp1ZPGE5h8+ykn7KOj+xCepkY
	 8Pytio4Sa8VZlU+iA9qbFB8TDXDDu2DFuEzyB8iRArcpAyCSLaYTViXY/LoKfrminqQ8w
	 XXSGDXdcIU9QhwO/6m4MqXQ2CRHnhffINZRlxR0+Rv8zk6+tfpP2j0oCANhKOz645nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3MfSfjs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EB3606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3MfSfjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832641F000D9;
	Wed, 30 Dec 2026 13:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639174;
	bh=I41t+2AGXmDiynJsVTa2cJ1sKPideBDc9oLTcm78r60=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=H3MfSfjsCRsN54l1WhLKb2zwuSkrPDjBRxf7cs34mNogegW9la5dUd8R3GpYLV8TV
	 ILSpdzG8iLcTHPCewvBui9XgW4X7RsmtMhfZVU0xsPT8k8hK44RHQ2OTU773RubNsi
	 MZ+DQoIGU4WXlSn349yBhUBYb5yX5zgP/ic009LRFZVLu+DmYGIViNd9xKy04adyl/
	 xemeGAlumfW1lUaMTvv00UkKBbcGWN030gX5XsBORdRLkIYsJfX/a70VSqnPV74oek
	 GY3TAun47gJAajKJKkH9AwmzvZ6coWn9iuR9OpIvhI265Qy6dKMRJUwalcLToSJl4s
	 WaIfXSlrzsUog==
Date: Wed, 30 Dec 2026 13:59:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Jagath Jog J <jagathjog1996@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 6/8] iio: imu: adis16475: check FILT_CTRL in
 adis16475_get_filter()
Message-ID: <20261230135923.1f359899@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-6-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-6-2b1df35ea10b@gmail.com>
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

On Mon, 14 Dec 2026 14:44:06 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> adis16475_get_filter() reads FILT_CTRL and uses its 3-bit filter size
> code as an index into adis16475_3db_freqs[] without a check. The table
> has seven entries, so code 7 reads past its end. The driver only writes
> codes 0 to 6 in adis16475_set_filter(). The data sheets of ADIS16500,
> ADIS16505 and ADIS16507 give the same range.
> 
> Extract the code with FIELD_GET(), check it against the table size and
> return -ERANGE.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Applied.

Thanks,

Jonathan

> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under ASan and UBSan. Not tested on
> hardware.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/imu/adis16475.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/imu/adis16475.c b/drivers/iio/imu/adis16475.c
> index 44520d9216a2..75214e4ce911 100644
> --- a/drivers/iio/imu/adis16475.c
> +++ b/drivers/iio/imu/adis16475.c
> @@ -417,13 +417,16 @@ static int adis16475_get_filter(struct adis16475 *st, u32 *filter)
>  {
>  	u16 filter_sz;
>  	int ret;
> -	const int mask = ADIS16475_FILT_CTRL_MASK;
>  
>  	ret = adis_read_reg_16(&st->adis, ADIS16475_REG_FILT_CTRL, &filter_sz);
>  	if (ret)
>  		return ret;
>  
> -	*filter = adis16475_3db_freqs[filter_sz & mask];
> +	filter_sz = FIELD_GET(ADIS16475_FILT_CTRL_MASK, filter_sz);
> +	if (filter_sz >= ARRAY_SIZE(adis16475_3db_freqs))
> +		return -ERANGE;
> +
> +	*filter = adis16475_3db_freqs[filter_sz];
>  
>  	return 0;
>  }
> 

