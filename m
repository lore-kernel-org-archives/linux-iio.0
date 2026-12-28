Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454949;
	b=f7o3yjOhoXRR3amtibTOCRK5sMyVr+f/R3fJnPMnnqzKiU6DFTvSSXy5nT4LhrfTwh1p
	 K1Md03UOog6VQ9h8pgesHycSkdRLH1b0g8VrFWlSBNTGAKURgvqd5mTR8Pld3D/oPEUBZ
	 dMbinscWClVu0GWHXyrGKyAabxTtEUfPwR1dQ3heMF5wfy7cW0gxAiOyo1Rx1/KY1dgBk
	 jdhH/q+FsH3AkSpn1Hhh7hvybLlkV4AOozTZ934v4+vPw0kl20efP4pybjk7elnHliQpj
	 vX/M/RulF606tnUq1cWvEVlIBEoy+HjwI/GuEYbDvKC6PZ9m8AIPnmQsOfKXcm/YZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454949;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0qctcp+x1GfbejA/kVmF1S/lmhcjslmwj+jKyfP4Lt4=;
	b=f9XZXCEedMcceNLPYkQJAMjJdNXdRuoBJURiOpGs/nM8NvlO0pddd8qHjqvtUKNl16Fd
	 DOKxJpvFRciKaNHpeODpUc5gyCLTDFNjwNRL8aVj31GGO4q7xdTfUcJ6NzvnHrAhamZCX
	 Lkj4+J7kL3htD48Wnq6OPNXYpg/2KzYOyuHbDSAwUBQNBCymutlESafCMfssToiyvJ4Ry
	 qtnxhzOmjh0XEIbA1E7qe4I8Qu7YSVX2nI0lzBFukd8G5Ia+Mln+saH8XCVkMt6DMfBR1
	 wiktRskTLpE8Kg6XfF/n/GE2cCdySPH5Asx8mH6P6Lz5c0lMgDGgMyl3Kl3QHk2ARBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjBEWQwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672DE606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 10:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjBEWQwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6D711F000D9;
	Mon, 28 Dec 2026 10:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454949;
	bh=0qctcp+x1GfbejA/kVmF1S/lmhcjslmwj+jKyfP4Lt4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kjBEWQwaTTbK9If4UK6/AiZfR4DBQp+JZGxKiA/+ZEEN8hE6qD9UPQVG4O1wl3D5o
	 mEM5JtIglb+YHelXS1O09YniHCJtTaxfBPaa7qC60vupXaPWLYcaA89Yoa/5ENVilU
	 7DpdnI9WMORGQhejK7KQJWH+jt5ClZdWYxnHemdNo9lepz+nAuKo+EZyYQk8Q7n5wc
	 TP2PyjVS9EE486PJmKV+EpvrTRg5wy1U05x2HMC1vSi3DWEPgtc0IT13ZTOP2zsEbU
	 QTSkoboFTr5H829/4/bWXi4tyoe3DxTYEaiIcqEnI47ODrvV0unC+9XA/K3HvbWcYL
	 Mwypbq3u8tvEA==
Date: Mon, 28 Dec 2026 10:49:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Qian Xiao <heyheyco@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Andrea Collamati <andrea.collamati@gmail.com>
Subject: Re: [PATCH v4] iio: dac: mcp4728: Update cached channel data only
 on success
Message-ID: <20261228104903.561e45bd@jic23-hlaptop>
In-Reply-To: <20261227170457.3223693-1-heyheyco@gmail.com>
References: <20261227170457.3223693-1-heyheyco@gmail.com>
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

On Sun, 27 Dec 2026 09:04:57 -0800
Qian Xiao <heyheyco@gmail.com> wrote:

> mcp4728_write_raw() mutates data->chdata[] before
> mcp4728_program_channel_cfg() sends the I2C transfer: IIO_CHAN_INFO_RAW
> assigns dac_value directly, and IIO_CHAN_INFO_SCALE updates ref_mode and
> g_mode via mcp4728_set_scale(). If the I2C transfer fails, the software
> cache retains values that never reached the DAC. Subsequent readbacks
> report the failed value, and powerdown exit, EEPROM store, or a later
> write to the other attribute on the same channel will program that
> uncommitted value into the chip because each Multi-Write frame carries
> all channel fields together.
> 
> Pass the target mcp4728_channel_data into mcp4728_program_channel_cfg()
> so mcp4728_write_raw() can stage updates in a local copy and commit it
> to data->chdata[] only after the I2C write succeeds. Add a mutex to
> struct mcp4728_data to serialize accesses to data->chdata[],
> data->powerdown, and I2C transfers across callbacks so concurrent
> operations cannot race across the snapshot, transfer, and cache update.
> This matches commit 098a4c37dc88 ("iio: dac: mcp4725: Update the cached
> DAC value only on success").
> 
> Fixes: 7b24a034ad90 ("iio: add MCP4728 I2C DAC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qian Xiao <heyheyco@gmail.com>

Applied, but note that this is to a temporary iio-fixes-for-7.5 branch and
I will be rebasing on rc1 before pushing that out as a stable branch, or
sending a pull request etc.

So there is still time for others to give additional feedback or tags
for this patch.

Thanks

Jonathan

> ---
> Changes in v4:
> - Add a comment explaining why mcp4728_write_raw() stages updates in a
>   local copy instead of taking a pointer into data->chdata[], and unify
>   the post-switch I2C program and cache commit (Andy Shevchenko).
> 
> Changes in v3:
> - Add a mutex to struct mcp4728_data (initialized via devm_mutex_init())
>   and guard all callbacks accessing data->chdata[], data->powerdown, or
>   the I2C bus (read_raw, write_raw, store_eeprom, get/set_powerdown_mode,
>   read_powerdown, suspend, resume) to prevent concurrent write_raw() and
>   other paths from racing across the snapshot, I2C transfer, and cache
>   update (Jonathan Cameron / Sashiko).
> 
> Changes in v2:
> - Wrap mcp4728_set_scale() parameters on logical borders (Andy Shevchenko).
> - Declare err/ret separately from the mcp4728_program_channel_cfg() calls
>   in mcp4728_suspend() and mcp4728_resume() (Andy Shevchenko).
> 
> v3: https://lore.kernel.org/linux-iio/20261220192422.4019683-1-heyheyco@gmail.com/
> v2: https://lore.kernel.org/linux-iio/20261220072708.3690592-1-heyheyco@gmail.com/
> v1: https://lore.kernel.org/linux-iio/20261218000142.2516396-1-heyheyco@gmail.com/
> 
> Compile-tested only (x86_64 defconfig + CONFIG_IIO=y, CONFIG_MCP4728=m,
> W=1, zero warnings). No MCP4728 hardware was available, so this was not
> runtime-tested.
> 
>  drivers/iio/dac/mcp4728.c | 76 ++++++++++++++++++++++++++++-----------
>  1 file changed, 56 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/iio/dac/mcp4728.c b/drivers/iio/dac/mcp4728.c
> index 1fe184d49fc5..e660bf4c5434 100644
> --- a/drivers/iio/dac/mcp4728.c
> +++ b/drivers/iio/dac/mcp4728.c
> @@ -14,12 +14,14 @@
>   */
>  
>  #include <linux/bitfield.h>
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
>  #include <linux/err.h>
>  #include <linux/i2c.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/sysfs.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/property.h>
>  #include <linux/regulator/consumer.h>
>  
> @@ -83,6 +85,7 @@ enum mcp4728_scale {
>  
>  struct mcp4728_data {
>  	struct i2c_client *client;
> +	struct mutex lock; /* protects chdata, powerdown, and I2C transfers */
>  	bool powerdown;
>  	int scales_avail[MCP4728_N_SCALES * 2];
>  	struct mcp4728_channel_data chdata[MCP4728_N_CHANNELS];
> @@ -122,6 +125,8 @@ static ssize_t mcp4728_store_eeprom(struct device *dev,
>  	if (!state)
>  		return 0;
>  
> +	guard(mutex)(&data->lock);
> +
>  	outbuf[0] = FIELD_PREP(MCP4728_CMD_MASK, MCP4728_SW_CMD);
>  
>  	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
> @@ -182,10 +187,9 @@ static const struct attribute_group mcp4728_attribute_group = {
>  	.attrs = mcp4728_attributes,
>  };
>  
> -static int mcp4728_program_channel_cfg(int channel, struct iio_dev *indio_dev)
> +static int mcp4728_program_channel_cfg(struct mcp4728_data *data, int channel,
> +				       const struct mcp4728_channel_data *ch)
>  {
> -	struct mcp4728_data *data	= iio_priv(indio_dev);
> -	struct mcp4728_channel_data *ch = &data->chdata[channel];
>  	u8 outbuf[3];
>  	int ret;
>  
> @@ -220,6 +224,8 @@ static int mcp4728_get_powerdown_mode(struct iio_dev *indio_dev,
>  {
>  	struct mcp4728_data *data = iio_priv(indio_dev);
>  
> +	guard(mutex)(&data->lock);
> +
>  	return data->chdata[chan->channel].pd_mode;
>  }
>  
> @@ -229,6 +235,8 @@ static int mcp4728_set_powerdown_mode(struct iio_dev *indio_dev,
>  {
>  	struct mcp4728_data *data = iio_priv(indio_dev);
>  
> +	guard(mutex)(&data->lock);
> +
>  	data->chdata[chan->channel].pd_mode = mode;
>  
>  	return 0;
> @@ -241,6 +249,8 @@ static ssize_t mcp4728_read_powerdown(struct iio_dev *indio_dev,
>  {
>  	struct mcp4728_data *data = iio_priv(indio_dev);
>  
> +	guard(mutex)(&data->lock);
> +
>  	return sysfs_emit(buf, "%d\n", data->powerdown);
>  }
>  
> @@ -333,8 +343,8 @@ static int mcp4728_find_matching_scale(struct mcp4728_data *data, int val,
>  	return -EINVAL;
>  }
>  
> -static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
> -			     int val2)
> +static int mcp4728_set_scale(struct mcp4728_data *data,
> +			     struct mcp4728_channel_data *ch, int val, int val2)
>  {
>  	int scale = mcp4728_find_matching_scale(data, val, val2);
>  
> @@ -343,15 +353,15 @@ static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
>  
>  	switch (scale) {
>  	case MCP4728_SCALE_VDD:
> -		data->chdata[channel].ref_mode = MCP4728_VREF_EXTERNAL_VDD;
> +		ch->ref_mode = MCP4728_VREF_EXTERNAL_VDD;
>  		return 0;
>  	case MCP4728_SCALE_VINT_NO_GAIN:
> -		data->chdata[channel].ref_mode = MCP4728_VREF_INTERNAL_2048mV;
> -		data->chdata[channel].g_mode   = MCP4728_GAIN_X1;
> +		ch->ref_mode = MCP4728_VREF_INTERNAL_2048mV;
> +		ch->g_mode = MCP4728_GAIN_X1;
>  		return 0;
>  	case MCP4728_SCALE_VINT_GAIN_X2:
> -		data->chdata[channel].ref_mode = MCP4728_VREF_INTERNAL_2048mV;
> -		data->chdata[channel].g_mode   = MCP4728_GAIN_X2;
> +		ch->ref_mode = MCP4728_VREF_INTERNAL_2048mV;
> +		ch->g_mode = MCP4728_GAIN_X2;
>  		return 0;
>  	default:
>  		return -EINVAL;
> @@ -364,6 +374,8 @@ static int mcp4728_read_raw(struct iio_dev *indio_dev,
>  {
>  	struct mcp4728_data *data = iio_priv(indio_dev);
>  
> +	guard(mutex)(&data->lock);
> +
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
>  		*val = data->chdata[chan->channel].dac_value;
> @@ -380,23 +392,39 @@ static int mcp4728_write_raw(struct iio_dev *indio_dev,
>  			     int val2, long mask)
>  {
>  	struct mcp4728_data *data = iio_priv(indio_dev);
> +	struct mcp4728_channel_data ch;
>  	int ret;
>  
> +	guard(mutex)(&data->lock);
> +
> +	/*
> +	 * Stage the update in a local copy so data->chdata[] stays intact if
> +	 * the I2C transfer fails.
> +	 */
> +	ch = data->chdata[chan->channel];
> +
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
>  		if (val < 0 || val > GENMASK(MCP4728_RESOLUTION - 1, 0))
>  			return -EINVAL;
> -		data->chdata[chan->channel].dac_value = val;
> -		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
> +
> +		ch.dac_value = val;
> +		break;
>  	case IIO_CHAN_INFO_SCALE:
> -		ret = mcp4728_set_scale(chan->channel, data, val, val2);
> +		ret = mcp4728_set_scale(data, &ch, val, val2);
>  		if (ret)
>  			return ret;
> -
> -		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
> +		break;
>  	default:
>  		return -EINVAL;
>  	}
> +
> +	ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
> +	if (ret)
> +		return ret;
> +
> +	data->chdata[chan->channel] = ch;
> +	return 0;
>  }
>  
>  static void mcp4728_init_scale_avail(enum mcp4728_scale scale, int vref_mv,
> @@ -458,12 +486,14 @@ static int mcp4728_suspend(struct device *dev)
>  	struct iio_dev *indio_dev = dev_get_drvdata(dev);
>  	struct mcp4728_data *data = iio_priv(indio_dev);
>  	unsigned int i;
> +	int err;
> +
> +	guard(mutex)(&data->lock);
>  
>  	data->powerdown = true;
>  
>  	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
> -		int err = mcp4728_program_channel_cfg(i, indio_dev);
> -
> +		err = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
>  		if (err)
>  			return err;
>  	}
> @@ -474,14 +504,16 @@ static int mcp4728_resume(struct device *dev)
>  {
>  	struct iio_dev *indio_dev = dev_get_drvdata(dev);
>  	struct mcp4728_data *data = iio_priv(indio_dev);
> -	int err			  = 0;
>  	unsigned int i;
> +	int err = 0;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
>  
>  	data->powerdown = false;
>  
>  	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
> -		int ret = mcp4728_program_channel_cfg(i, indio_dev);
> -
> +		ret = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
>  		if (ret)
>  			err = ret;
>  	}
> @@ -537,6 +569,10 @@ static int mcp4728_probe(struct i2c_client *client)
>  	i2c_set_clientdata(client, indio_dev);
>  	data->client = client;
>  
> +	ret = devm_mutex_init(&client->dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
>  	ret = devm_regulator_get_enable_read_voltage(&client->dev, "vdd");
>  	if (ret < 0)
>  		return ret;

