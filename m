Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568062;
	b=WLIEooqj4GzaPaTzhLctAOMvndXW39W9tiQlKVwO1CRiQffEDH4h50VJ7F5p/XhQFkBN
	 yUV0/Vwh76KXlGg9EhCYEcjIQwBVJujL4OkOQXTvTj66xDYctABf5sKwG3nvzHtOZvdai
	 FiKFlVRgvXmD4Cs0Sz+KTnM3VnGFHlPJBFwu58W/juKaCJVZW7aCHMLcvDHeUnYSzPJOu
	 JV3EbdYu/3B1KhxYwys1JiggmUU4aJ+8unnvxsCqkbTICjOQ6KSrsKTB28advcmfdIr1G
	 FDPkFOsF0KyjacMv3vRZ5iZJ88Km3dSJKci8U+7A8piDwF3mG+9BWqEAByRZlDOQcBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9IwVeTo2OMsjcEJQyhwpvKQJ8yjt9nXR9tvVbZuhMP0=;
	b=raoffwWeUxRU7+ZT1FSej8WjFDxPd0Z0pAzDl780IHHFWVoUTHBS6hrEx0DFmUU2nPrx
	 tz/IRDzpPxigihtmTNcCLWVKvxVoosGT4Miw203ytyNIRb9Gr5seNAKvxjt7P6r5y1ooo
	 O2Pxf/6jo/xmZ5tq910wVBrNYZYSM+eSyXi5OEB81P7VRQzVhbwcNhvuuzmZFhq95jGCs
	 ++Lhxj/0JfCbqhCjGGDvH9ogiS47o2ue17BCN1gVgqVPHkYp5zpoosQVzhx0UnbsVQTta
	 hG1PP8BFLecAbe+ONjw5Clg2sMPHsOHjEl0H9W4TGg+PEGogO+XuPbmYdqUMppc3apg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bne+czYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415A7606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 18:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bne+czYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7664B1F000D9;
	Tue, 29 Dec 2026 18:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568061;
	bh=9IwVeTo2OMsjcEJQyhwpvKQJ8yjt9nXR9tvVbZuhMP0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bne+czYYZzoz7D4BGUpNS9xFhdulgBqK1N4iS92cQ70+e6j2rU6wIblPJkoohi9Eu
	 vdH0YM5rITQzeCLi2HrEPMvvT36Whv1Jk7e76T1E34GakJOuAtnpJEGeCZWP2mRVSI
	 RL+dqwLIc4R2VbLN6HRwU8JkTuNlOE9mpr1TGjwTNIg1lVNcYoaFUclJTU02PXRwBI
	 qenSWPc9GVM/pMIBRpY/pbVS7LVHSjFQV3k3wdU6AUH6jnjrz2cJw7mg+daKxk9v1M
	 W7p8QwEabrQIRWg4fc0+wNDfdKvijnc5zPy46SPSdNWDUHkCAmFdZ1d0mNteYgOuJC
	 gdmgJ8eBbBNpA==
Date: Tue, 29 Dec 2026 18:14:13 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org,
 linux@analog.com, dlechner@baylibre.com, andy@kernel.org,
 l.rubusch@gmail.com
Subject: Re: [PATCH v2] iio: accel: adxl345: Clamp the inactivity period to
 255 seconds
Message-ID: <20261229181413.3bc9aa97@jic23-hlaptop>
In-Reply-To: <20261229131918.9132-1-istiaqmahbub84@gmail.com>
References: <20261229131918.9132-1-istiaqmahbub84@gmail.com>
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

On Tue, 29 Dec 2026 14:19:18 +0100
"Md. Istiaq" <istiaqmahbub84@gmail.com> wrote:

> Before commit f6f22950d925 ("iio: accel: adxl345: extend inactivity
> time for less than 1s"), adxl345_set_inact_time() used min(val_s,
> U8_MAX) to limit the period to the range of the 8-bit TIME_INACT
> register. Splitting the whole-second and sub-second paths dropped
> that limit.
> 
> Writing 300 seconds now programs 44 seconds while sysfs reports 300.
> Writing 256 seconds programs zero, which causes the driver to silently
> ignore a subsequent request to enable inactivity detection.
> 
> Restore the clamp so userspace that relied on the previous behaviour
> can still request periods above 255 seconds without a write error.
> Limit the value before calling the inactivity setter so the register
> and the cached period agree.
> 
> Fixes: f6f22950d925 ("iio: accel: adxl345: extend inactivity time for less than 1s")
> Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>

Applied to the fixes-togreg branch of iio.git and marked for stable.
That means any follow up cleanup will need to wait for it to be in a suitable
upstream for me to merge back into the togreg branch.

thanks,

Jonathan.

> ---
> Changes in v2:
> - Describe the previous 255-second limit and explain how
>   restoring that behaviour preserves existing userspace writes.
>   The code change is identical to v1.
> 
> v1: https://lore.kernel.org/linux-iio/20261226222721.51276-1-istiaqmahbub84@gmail.com/
> 
> Jonathan also asked about negative periods. The whole-second argument
> is u32, so -1 reaches the setter as an unsigned value. In the mock
> tests, writing -1 succeeded and programmed 0xff both before and after
> the fix. The reported period changed from -1 to 255 seconds. Rejecting
> negative input would be a separate change to the input handling.
> 
> Built with W=1 and tested on arm64 in QEMU using a mock I2C adapter
> for ADXL345 and ADXL375. A 300-second request programmed 255 seconds
> and read back as 255. After a 256-second request, enabling inactivity
> set bit 3 of INT_ENABLE. No physical hardware was tested.
>  drivers/iio/accel/adxl345_core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
> index 6c9080d88..88d77b0dc 100644
> --- a/drivers/iio/accel/adxl345_core.c
> +++ b/drivers/iio/accel/adxl345_core.c
> @@ -447,7 +447,7 @@ static int adxl345_set_inact_time(struct adxl345_state *st, u32 val_int,
>  {
>  	if (val_int > 0) {
>  		/* Time >= 1s, inactivity */
> -		return adxl345_set_inactivity_time(st, val_int);
> +		return adxl345_set_inactivity_time(st, min(val_int, U8_MAX));
>  	} else if (val_int == 0) {
>  		if (val_fract > 0) {
>  			/* Time < 1s, free-fall */
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

