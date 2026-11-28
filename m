Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907454;
	b=wHTvdyxp67p+gOTfW3L+sCjTDR2SlTCk1nNEKO2whNw3ASE/La5AkVYxAa8/6aWJvMmE
	 0cxGCr+wXvxCYeNT7sZDM+Z8qWmshACt+8pTLr6zlOCJ5QP+kq2QuPTSQlbNb15+Qk574
	 vT+SqscDbj/e73uv5BwGXwNgaBIvvMuMT62KhBUjlQ0QGlkd4a1pp0nqwALN3OTvptWqA
	 gJkQ01WDStg6sofSiGEheQ+aMXTn9v2N8CGXOnsNs2JvZrRSnop5+UpuVJ2YqjcSM85Wd
	 zNZFYCyne2gcZOSONNxJZPV87Wuw56F8OvzoAEdRMED/gcBn0t/HwURCQ0iFymq7evw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907454;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1gn8kMmSv3tomAEGLCEmJyPvWeflDI9IGl9qBlZB/AQ=;
	b=ElIhG+qEOXIOt0zwBOIRvsk+bzRJfjSwl/VYLwfkDnEVLuRYwfj/R9DQtO/FcFK1vC+9
	 gqfjOuxyRn9komu3BWplUG0fS6NA+/nfDOexTq6L/db/QWrHoaJOCVRnOlDvIdey7c1MR
	 2MhIJ/jmRXQIxYsi8mH2vYqAxfFbyWLuokxRoNxky5Isqx+VDER4tGlscjp4wqEMFMgqB
	 ldLjo44Lf8FCtSJY8DXpKi3D93SuxBaaMEx8GgT2Ef9OFb3d7HjSUlWIC1wP5mWPl4gAT
	 nIQ/uUWBm8Gy7SAslnAMnafUK2SnchiVHI/KkEp2u3O6ZYnLzm6X3+P12pstMpGFWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biu6+8Ui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C914A606A31C;
	Sat, 28 Nov 2026 23:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biu6+8Ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2783C1F00893;
	Sat, 28 Nov 2026 23:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907454;
	bh=1gn8kMmSv3tomAEGLCEmJyPvWeflDI9IGl9qBlZB/AQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=biu6+8UicTCnSBPuhvYgIeuz7+l8sQAnRSxrUXVxCLHdIXuWmcnrnJiTo9wtJUmhR
	 Opt+HPwE1JrgV589ZGjltd8WLME/7qmQuz+lNNxIZt2eYquXkfOC+gwxbp6EyT3b/p
	 IW0GtAF/UyF6gg4qLJDzf3NPBg+nhs1eW1OCqe3Wc/FwKu00UTrBzEgDRAmwB/Wa/d
	 rrizxpv54frs8JkHFoTkmj9oiDxlhcEjo9TEWujt5ZTwK2PiBs4+4ee0iPo9cuErdl
	 lLh1Bka6p/LdU6IdqJw3ehCGnxaeqmUPutTPgVDVAQZhOSK0vMuhcpSa+Hgfi4sZJp
	 LjNe/wxvJ9yow==
Date: Sat, 28 Nov 2026 23:10:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Lars-Peter Clausen <lars@metafoo.de>,
 linux@analog.com, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Radu Sabau <radu.sabau@analog.com>
Subject: Re: [PATCH v2 1/7] iio: imu: adis: Clear pointers after freeing in
 adis_update_scan_mode()
Message-ID: <20261128231047.3c7e5e67@jic23-hlaptop>
In-Reply-To: <20261123075122.373060-2-lee@kernel.org>
References: <20261123075122.373060-1-lee@kernel.org>
	<20261123075122.373060-2-lee@kernel.org>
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

On Mon, 23 Nov 2026 07:50:27 +0000
Lee Jones <lee@kernel.org> wrote:

> adis_update_scan_mode() frees both adis->xfer and adis->buffer at the
> start of a scan mode update without clearing either pointer to NULL.
> 
> In both adis_update_scan_mode_burst() and the non-burst path, adis->xfer
> is allocated before adis->buffer.  If the adis->xfer allocation fails,
> the function returns -ENOMEM while adis->buffer still holds the freed
> pointer from the previous scan configuration, causing a double-free on
> the next scan mode update or during device teardown in
> adis_buffer_cleanup().
> 
> Clear both pointers immediately after freeing them.
> 
> Fixes: aacff892cbd5 ("staging:iio:adis: Preallocate transfer message")
> Closes: https://sashiko.dev/#/bug/linux-966f0cd4-488a-4d69-b8a5-449c751365d2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
Given other work under review for this library I'm going to take this one
the slow route and queue it up for next merge window.

Applied to the testing branch of iio.git.

Thanks,

Jonathan

> ---
> 
> Cc: Radu Sabau <radu.sabau@analog.com>
> 
> v1 => v2:
>  - CC Radu Sabau (Jonathan)
> 
>  drivers/iio/imu/adis_buffer.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
> index 501da4eaef69..9d317b627eba 100644
> --- a/drivers/iio/imu/adis_buffer.c
> +++ b/drivers/iio/imu/adis_buffer.c
> @@ -74,7 +74,9 @@ int adis_update_scan_mode(struct iio_dev *indio_dev,
>  	__be16 *tx, *rx;
>  
>  	kfree(adis->xfer);
> +	adis->xfer = NULL;
>  	kfree(adis->buffer);
> +	adis->buffer = NULL;
>  
>  	if (adis->data->burst_len)
>  		return adis_update_scan_mode_burst(indio_dev, scan_mask);

