Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638819;
	b=4GRImawk/YkCiddQ0bEig7zXMO9iwlexRylGmYuZLW8GHqWgy4ayY4BzYQvQR5FsNkj9
	 9yOtfS7Z2YAqyNTX5Lh/U0I5OVerTnTgH9oCcuiYR7VzxXYBgQ9r2ojKXv48z4nFf3imu
	 7S0vWMtD77VdLzUzCdpcoWemA9Ie042sBG24oy/00Zv2HdemwNeONmFsp61JcoJD4kOjc
	 D4ObSNq7ptqk5JYzSeRgmxG9/R9om8+5LtUVbgJ+oz41UTe7tQeOvR0F+6rO7DSFvmVJ1
	 0trN1K3zA7IAeiqIpAWUzOYS5Uytv9gpzYCA2AzE+rinuq7iw9zDPJIPPpG010Z2A6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C1x2nb5NeTvprGRCNI91P2Uxu0MkeMvSD/i66l8lk1E=;
	b=e3F9UYajse2povbJy1d643A5XmY81u5UpjtEnEOvxx0PBcJWllL6ZVO4bbi8m3Ru4Wr6
	 QaxK2bmXB+oNOCTo0RBlZqua0b5w9J4y2At5EWbKMIvGhA4n5RzDpYIPq5q+IRUUprK6v
	 X0cP8fnjFXazCmgZqMZT9mJQB7L3JC0Zyj2bFLCSnGD41jI9hI0HblMVLKVEGj1/P+A4+
	 UMyQy5r9d6SFIluW2SCViGf3BsO7x1OYLnlfvtLV2Epy0yd0eY6uvZNmUdXGjoCAou7Uy
	 g7PDJhwz1qjbIUqkrNIs6Y8Gbkkq5h97yZROBpIG2+mvB4OT/5fcA+gE+PWyyOVakew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUOP5yVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD84606A684
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUOP5yVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AB2D1F000DA;
	Wed, 30 Dec 2026 13:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638818;
	bh=C1x2nb5NeTvprGRCNI91P2Uxu0MkeMvSD/i66l8lk1E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hUOP5yVMb033GqHtPsDNMiEf8w96ZrRmRNt6m4UZPSHK4b7i+veCcM+cSO7UrJc0N
	 Tvowjz9gxP8qDbwniPnaqrNlp1gAvXMXDs2XXnqlCS+MQoP71GErPrKzaj9cmiilp5
	 6mEniuAYWIakY1CJFI45Qby2T/6gFI5DEZOM/pCGRzptpb3wy0+cC3CO4DxQdR1K3v
	 6gb+SVBg1NYX58xXmDF5ldwAlZ5/C9faNekgqKcVsL9r1nsqFkZpDK96LNciLmXKMD
	 wvkHOWSH5iEYGcjx8rHZruOdCnMj4nRlOXNAZ4Avq2Y/YPPI7xcLED0f/aIuXr8Nm7
	 SFW2HfCIBgyBQ==
Date: Wed, 30 Dec 2026 13:53:27 +0000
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
Subject: Re: [PATCH 1/8] iio: imu: bmi323: check the sensor type in
 bmi323_read_raw()
Message-ID: <20261230135327.6b27fcf6@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-1-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-1-2b1df35ea10b@gmail.com>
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

On Mon, 14 Dec 2026 14:44:01 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> bmi323_iio_to_sensor() returns -EINVAL for a channel type other than
> IIO_ACCEL and IIO_ANGL_VEL. In the IIO_CHAN_INFO_SCALE case,
> bmi323_read_raw() passes the result to bmi323_get_scale() without a
> check, and bmi323_get_scale() uses it as an index into bmi323_hw[]. The
> call sits under the IIO_ACCEL and IIO_ANGL_VEL cases of a switch on
> chan->type, so the index is valid at run time.
Ok. So false positive that the compiler really should have been able
to see.. 
I suppose the 'fix' is harmless enough.

> 
> Clang still compiles a path for the -EINVAL index. Since the commit
> below added a check of scale_table_len, clang ends that path at the
> out-of-bounds read of scale_table_len, and objtool reports an
> unexpected end of section.
> 
> Check the result before use and return the error.
> 
> Fixes: 2eacc75d7040 ("iio: imu: bmi323: check the config fields used as table indices")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261212053950.k0iqQdgu-lkp@intel.com/
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> Reproduced with the robot's config and clang 18.1.8 for LoongArch. The
> warning is gone with this patch. Not tested on hardware.
> 
> Denis Rastyogin's patch [1] checks the result of the same helper in
> bmi323_read_avail(), bmi323_write_raw() and two other cases of
> bmi323_read_raw(). This patch adds the check in the scale case, where
> the warning comes from.
> 
> [1] https://lore.kernel.org/linux-iio/20260504111946.28315-1-gerben@altlinux.org/
> 
> I used an LLM to help with the reproduction and this patch.
> ---
>  drivers/iio/imu/bmi323/bmi323_core.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/imu/bmi323/bmi323_core.c b/drivers/iio/imu/bmi323/bmi323_core.c
> index 17f1d7e354aa..ad198da1874e 100644
> --- a/drivers/iio/imu/bmi323/bmi323_core.c
> +++ b/drivers/iio/imu/bmi323/bmi323_core.c
> @@ -1757,6 +1757,7 @@ static int bmi323_read_raw(struct iio_dev *indio_dev,
>  			   int *val2, long mask)
>  {
>  	struct bmi323_data *data = iio_priv(indio_dev);
> +	int sensor;
>  	int ret;
>  
>  	switch (mask) {
> @@ -1783,10 +1784,12 @@ static int bmi323_read_raw(struct iio_dev *indio_dev,
>  		switch (chan->type) {
>  		case IIO_ACCEL:
>  		case IIO_ANGL_VEL:
> +			sensor = bmi323_iio_to_sensor(chan->type);
> +			if (sensor < 0)
> +				return sensor;
> +
>  			*val = 0;
> -			return bmi323_get_scale(data,
> -						bmi323_iio_to_sensor(chan->type),
> -						val2);
> +			return bmi323_get_scale(data, sensor, val2);
>  		case IIO_TEMP:
>  			*val = BMI323_TEMP_SCALE / MEGA;
>  			*val2 = BMI323_TEMP_SCALE % MEGA;
> 

