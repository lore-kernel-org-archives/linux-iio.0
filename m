Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471797;
	b=sATNhT+QLU+TjYmeEfg9dregn5+PZeOx6XIKc1LXoTs2yvUlmoNcqoJ+NUvb0ElcV91+
	 Zf0bJe/eK9qOP2ln2QAkwTePoEvOk5YU5wErcwrotI4qxbgzt20/SirzZMEb0AHGX+FwG
	 CC8uYh3VPdpH0CzKvVbwDtNGnOQSQcV6aE/9APZOW92oQALmi2GaBOeeTePISNcbZZNjp
	 GH7+ywpnTV5Vr8QHj31Lns5tAUbOgcSPiVNhSauLrMMphp+84jpbVUhSuwgCZdOTipQzU
	 hiAvH6+R3a8+6XfMt50aXS63NSGv+ufE8s2E9jdPzwbn/tEoti4PauT2GmFsix/qunw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471797;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KGNtwAS/oetM/47ebapxveLnFkAhicKkquJpM5dnC20=;
	b=jysJpzLgUsVsZIutIw1CSBdD4nKpsYs+fkPd2gb4O2Cw6L+FI76SHb/XULkF9ea1/AWK
	 beSvu/+VjFdFx9k4Ul9EnLo+uRMv0EjFeEiKHbUU8Q/DKC4vDmbNYTqvi/g3/3kZHvGVZ
	 UaRbaTQblAJQCI4SFh1AcWouFD2EcjKmWcbkDMN5NQX7yOJB7oakV8khoD/9e4CywiN8D
	 jrQGBGz9bigPK0D2naJauf8NcAmRd9Rkf/R3cZ+m19FcHPNJaAO4bD9+rCa5lMXdtJr+c
	 gTXP/HMj4L0WPGbkRQVQO6fWbbcgCxqUyVQkDYs1orMVdmZETtDDfabAb0BjEIoMV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9IP56qy;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01659606A322;
	Sat,  5 Dec 2026 11:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01659606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9IP56qy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796471796; x=1828007796;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6bblorSl3KX8mwU7DUfZ7zcVnwZ4TO7Fbq/y10B8rvc=;
  b=A9IP56qyhcz4kKpYGbHv2B55hhSvCAhTFuUlF9kpIWrMDJLHvqiJCR9A
   ZKfUZkoMXfFHEZch97vq/u/MUQme3oAtjuvGnrXKOcdJihkWHc/J9B2FA
   CpAo58z1HnC8AUEzwEmH7oqGNviXFzlemGj84X6G5YeK68WUn37TTGdQw
   BLRWnph9zAB1YyWbEJ3TRARJXdAfOMfkfe43I1T6v5nVQKjRVCPAU2uum
   Fs2Sr8wkaJOvu9aEpjXkhRvsrTRYh6T3NucuI8xHBYtm+UT7hhtTIaFMQ
   YOw6H07begvwzoYBAZL+4xD5FIFZihW3TZ0NC+GyY/9TLmk/WR6y5e99k
   A==;
X-CSE-ConnectionGUID: Q8qWy21CQR2Ad7L4JMaZdQ==
X-CSE-MsgGUID: rKHv0f1SQZGs+yyEWsyZNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="111128"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="111128"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:56:35 -0800
X-CSE-ConnectionGUID: GhzUHGt9TP6qaL/9FxlKhg==
X-CSE-MsgGUID: mk/KfF9QS66yU5HJ3cd2cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14592920"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:56:32 -0800
Date: Sat, 5 Dec 2026 13:56:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Viral Patel <viral8854@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dixit Parmar <dixitparmar19@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: magnetometer: add Infineon TLE493D-W2B6
 driver
Message-ID: <axP77ultnBR88noG@ashevche-desk.local>
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
 <20261205-tle493d-v3-2-19fc44f81339@gmail.com>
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
In-Reply-To: <20261205-tle493d-v3-2-19fc44f81339@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 12:51:25PM +0530, Viral Patel wrote:
> Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> resolution and a built-in temperature sensor. Communication is via I2C.
> 
> The driver runs the sensor in master-controlled mode. As /INT is
> combined with the SCL pin, the interrupt and clock stretching are
> turned off.
> 
> Communication uses raw I2C transfers rather than regmap. Once the PR
> bit has been set, a plain read always begins at register 0x00, and the
> register address byte of a write also carries trigger bits.
> 
> Channel data can be read through sysfs and through a triggered buffer.

...

> +static int tle493d_read_raw(struct iio_dev *indio_dev,
> +			    const struct iio_chan_spec *chan, int *val,
> +			    int *val2, long mask)

Wrap logically

static int tle493d_read_raw(struct iio_dev *indio_dev,
			    const struct iio_chan_spec *chan,
			    int *val, int *val2, long mask)

...

> +static void tle493d_reset(struct tle493d_data *data)
> +{
> +	struct i2c_adapter *adap = data->client->adapter;
> +	static const struct {
> +		u16 addr;
> +		char read_write;
> +	} frames[] = {
> +		{ 0x7f, I2C_SMBUS_READ },
> +		{ 0x7f, I2C_SMBUS_READ },
> +		{ 0x00, I2C_SMBUS_WRITE },
> +		{ 0x00, I2C_SMBUS_WRITE },
> +	};

No need, see below how.

> +	if (!i2c_check_functionality(adap, I2C_FUNC_SMBUS_QUICK)) {
> +		dev_dbg(&data->client->dev, "adapter cannot send the reset sequence\n");
> +		return;
> +	}
> +
> +	/* The reset frames are not acknowledged, so ignore the return values */
> +	for (unsigned int i = 0; i < ARRAY_SIZE(frames); i++)
> +		i2c_smbus_xfer(adap, frames[i].addr, 0, frames[i].read_write, 0,
> +			       I2C_SMBUS_QUICK, NULL);

You don't need the above table, just do two loops:

	for (unsigned int i = 0; i < 2; i++)
		i2c_smbus_xfer(adap, 0x7f, 0, I2C_SMBUS_READ, 0, I2C_SMBUS_QUICK, NULL);
	for (unsigned int i = 0; i < 2; i++)
		i2c_smbus_xfer(adap, 0x00, 0, I2C_SMBUS_WRITE, 0, I2C_SMBUS_QUICK, NULL);

The comment has to explain double reads and writes

> +	fsleep(TLE493D_RESET_DELAY_US);
> +}

...

> +static int tle493d_init(struct tle493d_data *data, unsigned int iicadr)
> +{
> +	struct device *dev = &data->client->dev;
> +	unsigned int hwv, id;
> +	u8 mod1;
> +	int ret;
> +
> +	/*
> +	 * After reset the sensor uses a 2-byte read protocol which plain I2C
> +	 * reads cannot handle, so MOD1 has to be written before any read. MOD2
> +	 * is not known yet and FP is computed with its reset value, PRD = 0.
> +	 * Clock stretching and the interrupt are disabled because /INT shares
> +	 * the SCL pin.
> +	 *
> +	 * Every MOD1 write also sets IICadr, which selects the address the
> +	 * sensor responds on, so it must match the address the device is
> +	 * already on or the sensor moves to another address.
> +	 */
> +	mod1 = FIELD_PREP(TLE493D_MOD1_IICADR, iicadr) | TLE493D_MOD1_PR |
> +	       TLE493D_MOD1_CA | TLE493D_MOD1_INT |
> +	       FIELD_PREP(TLE493D_MOD1_MODE, TLE493D_MOD1_MODE_MASTER);

Rewrap to improve readability:

	mod1 = FIELD_PREP(TLE493D_MOD1_MODE, TLE493D_MOD1_MODE_MASTER) |
	       FIELD_PREP(TLE493D_MOD1_IICADR, iicadr) |
	       TLE493D_MOD1_PR | TLE493D_MOD1_CA | TLE493D_MOD1_INT;

> +	ret = tle493d_write(data, TLE493D_REG_MOD1, mod1, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to write MOD1\n");
> +
> +	ret = tle493d_read(data, data->regs, TLE493D_NUM_REGS);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read registers\n");
> +
> +	hwv = FIELD_GET(TLE493D_VER_HWV, data->regs[TLE493D_REG_VER]);
> +	if (hwv != TLE493D_VER_HWV_B21)
> +		dev_info(dev, "unknown hardware version %u\n", hwv);
> +
> +	id = FIELD_GET(TLE493D_TEMP2_ID, data->regs[TLE493D_REG_TEMP2]);
> +	if (id != iicadr)
> +		dev_info(dev, "unexpected ID %u, expected %u\n", id, iicadr);
> +
> +	/*
> +	 * Full range, temperature and Bz enabled, no trigger via Config. This
> +	 * also sets a valid CP, which is not the case after reset.
> +	 */
> +	ret = tle493d_write(data, TLE493D_REG_CONFIG, 0, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to write Config\n");
> +
> +	return 0;
> +}

...

With the above being addressed, feel free to add
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


