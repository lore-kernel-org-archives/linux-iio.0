Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644803;
	b=RSnzyTAMnDyVQdiJrCv/e8YpOYFx/gj185adquu7e1kZuml17x0UXgMsdZzIkzFZLa8T
	 v7xv3axrvEqktBEqrNJ8pMXE/0griIBMRYVqyAGDOwM3oRFwIw5pDIxatuj8aInnPvlAh
	 nEtP1Bz7TGEMGaFENBOmHrLfHqtpM01k+w+36pj7LM/ID+aroT/VofgZimcBxKI85ydD0
	 3uKe0yMvscgnm7f1FTUn7DGVEIf23UaUzv41d3Fk68aof2FE76BFjYvSOtH5GyvdpLUpO
	 Sur2yFExy8ILIWvishs1ldxFiN+5enO2BmeHrGaChUyWu90xWjRfyilPBSXa8r/ktPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644803;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=YCV2+E8HcwVBTUNHD6kLbBwu8CDW6kT2g3O6cikzIv4=;
	b=ZlQf2lrPCvYO5rHCFU6otBrpm4QN7QhvTGLkuYfxydUgOqSaiIeAJFU5Ru3ZSXHgXNbT
	 Rd4jpY021m/FdV/WthcfzP7WpBJZr2b7AxL5ghLBz9HNF9H4Y48IGrROdmKrKPQbyfGOo
	 Xk/sR9HGXHr9PfztrK/Ucnv//HmK43LdW1KeveJAM1/lxPtJ0Eabf9x0R+ZICPzoJJHJe
	 mnYntqfR41L54sAFL32JMtzCZE7nZRsxYe9dvhFjdL8XtHzbJmXqFcYWUXZ9TQTm9qcTb
	 vlXB9eYO9SoJL3OVRzEdnhbw6RtQOs8SIRg0mavanyLSqPlOVVbE3WkaFgOzJr4S0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxj9o8WS;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBA0606A6A1;
	Mon,  7 Dec 2026 12:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBA0606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxj9o8WS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796644804; x=1828180804;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YCV2+E8HcwVBTUNHD6kLbBwu8CDW6kT2g3O6cikzIv4=;
  b=jxj9o8WSthSSZegU+mSwZ6zljxuyvc7wxv2TYkcQ4vugI1Dz87MWXzGE
   MzajH1pITO64UuMti6DqfZs0NvaqtWNgKk/K4bqSlZSY+AfIfKqj68ejK
   qT93x2DK9vEFkdIdGWfRQ81nReATxq6M0ET1v+o3g6bxT+N9IczWVnMsi
   b8hJrK/OpmtLQQuXfzCvD88WV9OTGHzHXN1M3FAHJMBtg1/HY2xMsn3yQ
   PqdITSiCg/TiNH0Etuum2WBwAUYxPJYi20kPx/mEh2tMmkhUKSG2aeB7B
   BwSD37oJBl9h/QWUjA5v3zkRcJFVNd48+IwUL3plLEukSh3K+YHcfzw6n
   A==;
X-CSE-ConnectionGUID: SBhgtvfuS/qbD9hBYDbLRw==
X-CSE-MsgGUID: D81JIQpiRbKDfak+nz29GQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5454647"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5454647"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:00:03 -0800
X-CSE-ConnectionGUID: mUmlv1weR4OJ7/tx400NXg==
X-CSE-MsgGUID: ZzdiVW8RRS6hmhqZJi5lTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14728351"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:00:00 -0800
Date: Mon, 7 Dec 2026 13:59:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: robertijtsma@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
Message-ID: <axafvRaD8vIEnxzP@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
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
In-Reply-To: <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 08:31:03PM +0100, Robert Ijtsma via B4 Relay wrote:
> 
> Add an IIO driver for the ams OSRAM TCS3430 ambient light and CIE 1931
> XYZ tristimulus color sensor (found at I2C address 0x39 on devices such
> as the Microsoft Surface Pro X).
> 
> Unlike the older TAOS RGBC drivers (tcs3414, tcs3472) that use the 0x80
> COMMAND-bit SMBus protocol and RGBC channels, and unlike the banked
> MAZeT/JENCOLOR as73211 driver, the TCS3430 uses ams's direct-addressed
> 0x80..0xdd register map and exposes Z, Y, IR1, and X tristimulus channels.
> 
> The driver exposes:
> - Illuminance (photopic Y channel) with lux/count scale
> - Modified intensity channels for CIE 1931 X, Y, Z, and IR1 with
>   per-channel (nW/m^2)/count scales derived from datasheet Figure 8
> - Per-channel scale and shared integration time controls via the IIO GTS
>   helper across 1x/4x/16x/64x/128x gain and 50.04/100.08/200.16/400.32 ms
>   integration time settings
> - Regulator management and system sleep suspend/resume support
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X).

...

> +struct tcs3430_scale_spec {
> +	int max_scale_int;
> +	int max_scale_nano;
> +};

Useless. Just use 2D int array directly.

...

> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> +						     prev_time, val2,
> +						     &new_gain, &gain_in_range);
> +	if (ret)
> +		return ret;
> +	if (!gain_in_range)
> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);

Why is it not a problem? new_gain is still supplied below...

> +	time_sel = iio_gts_find_sel_by_int_time(gts, val2);
> +	if (time_sel < 0)
> +		return time_sel;
> +
> +	gain_sel = iio_gts_find_sel_by_gain(gts, new_gain);
> +	if (gain_sel < 0)
> +		return gain_sel;
> +
> +	ret = tcs3430_apply_itime(data, time_sel);
> +	if (ret)
> +		return ret;
> +
> +	return tcs3430_apply_gain(data, gain_sel);

...

> +static int tcs3430_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct tcs3430_data *data;
> +	struct iio_dev *indio_dev;
> +	unsigned int dev_id, i;

'i' is local to the loop.

> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	ret = devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
> +
> +	data = iio_priv(indio_dev);
> +	data->regmap = devm_regmap_init_i2c(client, &tcs3430_regmap_config);
> +	if (IS_ERR(data->regmap))
> +		return dev_err_probe(dev, PTR_ERR(data->regmap),
> +				     "failed to initialize regmap\n");

> +	for (i = 0; i < TCS3430_NUM_CHANS; i++) {

	for (unsigned int i = 0; i < TCS3430_NUM_CHANS; i++) {

> +		ret = devm_iio_init_iio_gts(dev,
> +					    tcs3430_max_scales[i].max_scale_int,
> +					    tcs3430_max_scales[i].max_scale_nano,
> +					    tcs3430_gain_sel,
> +					    ARRAY_SIZE(tcs3430_gain_sel),
> +					    tcs3430_itime_sel,
> +					    ARRAY_SIZE(tcs3430_itime_sel),
> +					    &data->gts[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	data->gain_sel = TCS3430_DEFAULT_GAIN_SEL;
> +	data->atime = TCS3430_DEFAULT_ATIME_SEL;
> +	i2c_set_clientdata(client, data);
> +
> +	ret = devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(data->regmap, TCS3430_REG_ID, &dev_id);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read device ID\n");
> +	if ((dev_id & TCS3430_ID_MASK) != TCS3430_ID_VAL)
> +		dev_info(dev, "unexpected part ID 0x%02x\n", dev_id);
> +
> +	ret = tcs3430_init_hw(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to initialize device\n");
> +
> +	ret = devm_add_action_or_reset(dev, tcs3430_power_off, data);
> +	if (ret)
> +		return ret;
> +
> +	indio_dev->name = "tcs3430";
> +	indio_dev->info = &tcs3430_info;
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = tcs3430_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(tcs3430_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}

-- 
With Best Regards,
Andy Shevchenko


