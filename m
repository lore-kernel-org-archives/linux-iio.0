Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900491;
	b=a0vK0Pfp9IRaOJjjWUXRoTLZgdhRUvClBZfSvp4pExh6uBuFc/PsiuUVBO8RDyIWx73i
	 pmIG6RYeAAttzZhivbVE+Y4chkp/v98QFcskSZx9yti9DH6RLCM8t3aQpv6vi9pxCGPOp
	 cDXEmPRJ+yiYCYpAGq+tXVEzgbKEynlt7W3CUkLgcer3Ebob4Tdmcdg/6GaLLJXZjX29F
	 spIeFbIxlwBzqzV81heeVkJkmVUXwPBTPZIOZ63QKfrKzFj85ji1MpLGMDM0AumThwBYN
	 1j+eFy+F/jq3r3zBrhD0+Wn1sCfsgLdyo+4A53X/VSeoCOY1HT9wf3qdz+orzm7neWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900491;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZqGi7nsfyAinP2tRYurMMh3Ndbn0flwFUNgcb0eGmfA=;
	b=jKytsJ/rkWtOxjIJPgyDn1Jmy6R99/PBTzA8LSQa49i/15CP4RkXSOu3g527DySlYqBr
	 Urynq+9Cl47HkJUahPGYn+lElvCSoUHvpZiopCiDC4EEZjMB8CcchYtVi/73WfZfC/lNK
	 HI3bBT9ALqS6RZDrkaCZs4mkFz1tRhjjjKhrMy+C8PmmCCBkXDpgRVOmb1vCAm6gt/cez
	 j+6YalFBmPNBm8lQ6VU4F8M4xyroggXTl4Q5nxFyGrW67DR6aQZhQz+vF8FpGljMPynQm
	 6qnWmEsgq7r6wii3RCLzzb5URCXtXdU5Vhu/e3yeGaZoK4fvfI+6e5UmJXKohs5cfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kwb/1up5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D494606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwb/1up5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558681F000CA;
	Sat,  2 Jan 2027 14:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900491;
	bh=ZqGi7nsfyAinP2tRYurMMh3Ndbn0flwFUNgcb0eGmfA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Kwb/1up5fmVdtF3n46i70IaCMiXCKt4EMJjeygaBSC2fRwajoNpT/pGZXoNfCDqmf
	 v+40pJWdG4uBbQmnk3idaSMH590cJjmH/WIATGoB8oSPG84/gDpNNdt/XZpVwOZWSL
	 oCgugY182Ky7CKD+Ek4xr4sX3bEG6SFEZcY9Sx3PQzXbAP0c8YszhGOuoNV7PYcU0U
	 HTJxKol7O4gGmDMzCAVgHcX4E/urLSAllpI7LyoUdcfkDCCa85wWoAU5oHTM0peZOm
	 LXXZC8zZs47oUadkTnBNGh17Za+/1Btoc18MjBfP+oAlBBqUPszQn488ViZkQySYxu
	 +JqJwZekDTkog==
Date: Sat, 2 Jan 2027 14:34:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, carlos.song@nxp.com, rjones@gateworks.com
Subject: Re: [PATCH 3/4] iio: imu: fxos8700: Serialize configuration and
 sample access
Message-ID: <20270102143442.300b10e6@jic23-hlaptop>
In-Reply-To: <20270101141356.66-4-carsonwhite060@gmail.com>
References: <20270101141356.66-1-carsonwhite060@gmail.com>
	<20270101141356.66-4-carsonwhite060@gmail.com>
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

On Fri,  1 Jan 2027 23:13:55 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> Regmap serializes individual transfers but a range change spans a
> read, a switch to standby, a range write and a restore. A sampling
> rate update between the read and the restore can be lost.
> 
> Use a per-device mutex for both IIO callbacks. This keeps register
> updates together and protects the shared sample buffer from the
> bulk read through extraction of the requested axis.
> 
> Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>
A few trivial things inline.

> ---
> In a local KUnit test, two work items each completed 32 updates.
> The final scale and rate matched both requests. A separate check
> observed the mutex held on all 15 register callbacks exercised.
> These tests do not cover every possible interleaving.
> 
> Coevon helped trace the driver callbacks. Codex assisted with the
> analysis, changes, local tests and write-up. No hardware test.
> 
>  drivers/iio/imu/fxos8700_core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
> index a3d505e94..0f313e836 100644
> --- a/drivers/iio/imu/fxos8700_core.c
> +++ b/drivers/iio/imu/fxos8700_core.c
> @@ -7,6 +7,7 @@
>   * TODO: Buffer, trigger, and IRQ support
>   */
>  #include <linux/module.h>
> +#include <linux/mutex.h>

cleanup.h as well unless it's already there.


>  #include <linux/regmap.h>
>  #include <linux/bitops.h>
>  #include <linux/bitfield.h>
> @@ -166,6 +167,8 @@
>  struct fxos8700_data {
>  	struct regmap *regmap;
>  	struct iio_trigger *trig;
> +	/* Serialize standby transitions and access to the shared sample buffer. */
> +	struct mutex lock;
>  	__be16 buf[FXOS8700_DATA_BUF_SIZE] __aligned(IIO_DMA_MINALIGN);
>  };
>  
> @@ -546,6 +549,8 @@ static int fxos8700_read_raw(struct iio_dev *indio_dev,
>  	int ret;
>  	struct fxos8700_data *data = iio_priv(indio_dev);
>  
> +	guard(mutex)(&data->lock);
> +
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
>  		ret = fxos8700_get_data(data, chan->type, chan->channel2, val);
> @@ -572,6 +577,8 @@ static int fxos8700_write_raw(struct iio_dev *indio_dev,
>  {
>  	struct fxos8700_data *data = iio_priv(indio_dev);
>  
> +	guard(mutex)(&data->lock);
> +
>  	switch (mask) {
>  	case IIO_CHAN_INFO_SCALE:
>  		return fxos8700_set_scale(data, fxos8700_to_sensor(chan->type),
> @@ -692,6 +699,7 @@ int fxos8700_core_probe(struct device *dev, struct regmap *regmap,
>  	data = iio_priv(indio_dev);
>  	dev_set_drvdata(dev, indio_dev);
>  	data->regmap = regmap;
> +	mutex_init(&data->lock);

	ret = devm_mutex_init();
	if (ret)
		return ret;

>  
>  	ret = fxos8700_chip_init(data, use_spi);
>  	if (ret)
> 

