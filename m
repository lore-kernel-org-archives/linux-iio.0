Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423408;
	b=RKSSvQbA90o4odvshLrc/Q5sRG1xBJP8SPJ/bC347VR6msT8NstXiybvPBgTw3qDj0Eu
	 QXWIBMFG+/w0N20RrdFCeZ9kjSNnipK/xoGV/HzgRy1Ue4/ZWnrwFkeANLUEQTrCtt5aB
	 FpXND7kaTuJdMWohvr5Mb2tgyfxTfs01f0SFihBAFzYWgoHkY3Wfn5EPE7z124jQh5kPh
	 x2gHDVlg6fGgchxfzheL/B/4DBqj9lkuq/I+NjwvUVgnOcPZrYqYf6dQYYjuqxklpWoBx
	 dmw/KAtAV9VsDWdZ9UR45xfwCnjZ0jT8w5gNNW9vT8j0dC852KtqRaZbnVg4ACTcMTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=eML5HFrYVs3FPga6+Qew3/bo4lyKNOQVn6YurZyNnAE=;
	b=VvQiRICVdfoDrDnMKcdUrV9wd/W0yP3Z+JbcPdv6C5ONCbpSz0bVnbi+5eTa1ohS8DVP
	 Uu0RbKRiBjEY46kI9SWgQDtFHrbdRvKn55xN7kE2Y6RYPBXGpoNkrfABg1co445nGCHKo
	 QxaQWhfPVI0tO9yZJoyVzL8iZvA1HpIIyoRMuEK1po4eK8Cy1HBEBKhqLDYemaltjydPg
	 clWt3q14F2psTQoeI2CBUCrVC3i3845wiCvB5X4dNRhoTMQvmPA0D7YFK6k1vpExCFs+J
	 YgzfFGlvPnKtfVPTWShmMJA9jf5L24GWyygWXpU5waWmdptBZ54vZgd7by36jQqrFrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHWSjR66;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B868E606A31D;
	Wed, 16 Dec 2026 12:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B868E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHWSjR66
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423408; x=1828959408;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eML5HFrYVs3FPga6+Qew3/bo4lyKNOQVn6YurZyNnAE=;
  b=lHWSjR66bRf0Xy4Xyhou/ICp/ljE0NRjsNRDgrzAIaEmXbH0iy7gU0i2
   6lvj31H4bwJ65LS6O1Ovqz4LORvFD9Paaibc2uUYxBCvHxXXumTDfND1o
   Ss9lF7ZeCo7ycwaHJRW0y4S9+HZeFbgc5ye+b05x3qK7x6pDJfv9gi+Qm
   GKtMvJie58iS8eyz4akjxMOPrn8S+w3L8HLCb4UkQz9e9+f7fhCbzy4Xi
   MmMjGZZrOq1eCsn+cUdpJV1zuK5oiyGdzT5b5FYRoVWuUTc2QyqVNgyJq
   h/1Erb3FnNw28r8JZwLCuzrxdva7q1KeLRKvtBUKn0+B4EfchGpJNef8e
   A==;
X-CSE-ConnectionGUID: 3PV8hdsOQX6Cubhi7y61YA==
X-CSE-MsgGUID: 8OYgMV1xRc6Iy6YD9ls0bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6638222"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6638222"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:16:47 -0800
X-CSE-ConnectionGUID: B3sHX4f3S7WNGjk6k3Q1/w==
X-CSE-MsgGUID: 6pcwoWwwQse43e9y1kdTkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18002842"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:16:45 -0800
Date: Wed, 16 Dec 2026 14:16:43 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chang Yu <marcus.yu.56@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: light: as7343: add support for configurable gain
Message-ID: <ayKBK0YI_4AWuIRT@ashevche-desk.local>
References: <20261216055253.33825-1-marcus.yu.56@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216055253.33825-1-marcus.yu.56@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 09:52:53PM -0800, Chang Yu wrote:
> The AS7343 sensor supports 13 gain settings ranging from 0.5x to
> 2048x, controlled by the AGAIN bits of the CFG1 register. The driver
> currently hardcodes the gain to 64x during device setup and does not
> expose it to userspace.
> 
> Implement IIO_CHAN_INFO_HARDWAREGAIN for reading and writing the gain,
> along with the corresponding available attribute listing all supported
> values. The gain is calculated as 2^(AGAIN - 1), with AGAIN values
> from 0 to 12.
> 
> Store the CFG1 register value in the driver's private data so that the
> current gain can be reported without issuing an I2C read on each query.

...

> +struct as7343_gain_entry {
> +	int val;
> +	int val2;
> +};

Useless abstraction. Use 2D integer array.

...

> +static const struct as7343_gain_entry as7343_gain_table[] = {
> +	[AS7343_CFG1_AGAIN_X0_5]  = {.val = 0,		.val2 = 500000},
> +	[AS7343_CFG1_AGAIN_X1]    = {.val = 1,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X2]    = {.val = 2,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X4]    = {.val = 4,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X8]    = {.val = 8,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X16]   = {.val = 16,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X32]   = {.val = 32,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X64]   = {.val = 64,		.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X128]  = {.val = 128,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X256]  = {.val = 256,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X512]  = {.val = 512,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X1024] = {.val = 1024,	.val2 = 0},
> +	[AS7343_CFG1_AGAIN_X2048] = {.val = 2048,	.val2 = 0},

With that done, drop all this fancy indentation that makes harder to maintain
and tend to unneeded churn in the future.

> +};

...

> +static int as7343_gain(u8 again, int *val, int *val2)
> +{
> +	if (again >= ARRAY_SIZE(as7343_gain_table))
> +		return -EINVAL;

> +	const struct as7343_gain_entry *entry = &as7343_gain_table[again];

No. We do not allow arbitrary places for variable definitions with only few
	exceptions none of which is the case here.

> +	*val = entry->val;
> +	*val2 = entry->val2;
> +	return 0;
> +}

...

>  struct as7343_data {
>  	struct regmap *regmap;
> -	/* Ensures reads don't stomp on each other */
> +	u8 cfg1;
> +	/* Ensures reads and writes don't stomp on each other */
>  	struct mutex mutex;
>  };

Strictly speaking the comment update and move should be in a separate patch,
but it's not so big, I leave it to Jonathan to accept or ask for a split.

...

> +	switch (mask) {
> +	case IIO_CHAN_INFO_HARDWAREGAIN: {
> +		const struct as7343_gain_entry *entry;
> +		u8 reg_val;

> +		if (val < 0 || (val != 0 && !is_power_of_2(val)))
> +			return -EINVAL;
> +
> +		/*
> +		 * Gain is calculated as 2^(AGAIN - 1).
> +		 * Therefore AGAIN is log2(gain) + 1.
> +		 */
> +		if (val == 0)
> +			reg_val = AS7343_CFG1_AGAIN_X0_5;
> +		else
> +			reg_val = ilog2(val) + 1;
> +

Let's rewrite this in the following way

		/* HW doesn't accept negative values */
		if (val < 0)
			return -EINVAL;

		/*
		 * Gain is calculated as 2^(AGAIN - 1).
		 * Therefore AGAIN is log2(gain) + 1.
		 */
		if (val == 0)
			reg_val = AS7343_CFG1_AGAIN_X0_5;
		else if (is_power_of_2(val))
			reg_val = ilog2(val) + 1;
		else
			return -ERANGE;

> +		if (reg_val >= ARRAY_SIZE(as7343_gain_table))
> +			return -EINVAL;
> +
> +		entry = &as7343_gain_table[reg_val];
> +		if (entry->val != val || entry->val2 != val2)
> +			return -EINVAL;

> +		data->cfg1 &= ~AS7343_CFG1_AGAIN;
> +		data->cfg1 |= FIELD_PREP(AS7343_CFG1_AGAIN, reg_val);

FIELD_MODIFY()

> +		return regmap_update_bits(map,
> +					  AS7343_CFG1_REG, AS7343_CFG1_AGAIN,
> +					  data->cfg1);
> +	}
> +
> +	default:
> +		return -EINVAL;
> +	}

...

> +static int as7343_write_raw(struct iio_dev *indio_dev,
> +			    struct iio_chan_spec const *chan,
> +			    int val, int val2, long mask)
> +{
> +	struct as7343_data *data = iio_priv(indio_dev);
> +	struct regmap *map = data->regmap;
> +	struct device *dev = regmap_get_device(map);
> +	int write_ret;
> +	int ret;
> +
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dev, pm);
> +	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&data->mutex);

> +	// Must enter IDLE state before configuration.

Keep a consistent style.

> +	ret = regmap_clear_bits(map, AS7343_ENABLE_REG, AS7343_ENABLE_SP_EN);
> +	if (ret)
> +		return ret;
> +
> +	write_ret = as7343_write_config(data, map, val, val2, mask);
> +
> +	ret = regmap_set_bits(map, AS7343_ENABLE_REG, AS7343_ENABLE_SP_EN);
> +	if (ret)
> +		return ret;
> +
> +	return write_ret;
> +}

...

> +static const int as7343_gain_avail[] = {

Make it 2D array.

> +	0, 500000,	/* 0.5x */
> +	1, 0,		/* 1x */
> +	2, 0,		/* 2x */
> +	4, 0,		/* 4x */
> +	8, 0,		/* 8x */
> +	16, 0,		/* 16x */
> +	32, 0,		/* 32x */
> +	64, 0,		/* 64x */
> +	128, 0,		/* 128x */
> +	256, 0,		/* 256x */
> +	512, 0,		/* 512x */
> +	1024, 0,	/* 1024x */
> +	2048, 0,	/* 2048x */
> +};

How does this differ from as7343_gain_table?

-- 
With Best Regards,
Andy Shevchenko


