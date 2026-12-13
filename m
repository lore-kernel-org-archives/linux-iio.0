Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131189;
	b=PrlucW1JMyhSA3sMzCIFjo4TdCv7fzvIfOuZexzRyHWSeDfdvWS6W+9FNo7ud+dbiduS
	 WV0wWr1N8b4w9QM+UuotEd159FO/EefD7RzNXjrkeUaPvhJtEhhFkirySri5QUZIUZ36u
	 QGWv3g+B5GT0bcEbZr6Po1qLyBER/48fKTp4/1Td1tMlYUFTKer3k5ZyFGLVfMGNpe7q7
	 L4EGeB9NeVIlFLhmX2AL0ddDpmyYDLaYdNRqWEF4hYywg7PgO/k4zbO2xnrxFFjCakX+R
	 9JeGfJOxX26I6C8dwKr9f44GZ3Nzp5kGcWhxXcqAcc4R/fm0SNdfqudqBub4dltF2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131189;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s3Xf3iWLZymzHBCq+HDiIyHSFK1mCJ4om47oisa5JNE=;
	b=cD/ONInYpDc6RrkqhazmI8vf7wyvKcPLPGwFhoeT1BBhwQT50UU9WrjUHA6RE6QJR4H3
	 i+B+ryLXxPtZkWUciofnumn3mLa/cu4ibcp18Ib5nkeT+qp+DZ02L1plzVntFIgqEgKnB
	 zA0FIzG3kcG5JECvW/1CGCeOng20rjT8cSHTB4aRWD6kz8+QVjYzcd5sPV+muEAcPnTlb
	 0fP0gZcoNf2CGPyfSgsTLx8/eFerC+stzvgdRE/5EnhCWr/+0+f2Qt+dF9PJTUywy6XCe
	 Dip749UIcYLq2nHe2uIRwZbCFxPhr5+gTc3BFqZxxc+46zylo9pOtLKX8097HidywrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nj6nR54Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3E1606A327;
	Sun, 13 Dec 2026 03:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nj6nR54Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EAE1F00936;
	Sun, 13 Dec 2026 03:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131188;
	bh=s3Xf3iWLZymzHBCq+HDiIyHSFK1mCJ4om47oisa5JNE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nj6nR54QMtFm0FmmLwQrPqNj86IJrrtp+C9wGSyExjpjJwuIsFEsnlSzv0pbnezxY
	 w6Nk21MYYHazYhyrSUNslSHVXY9v369IrY8E3xm/T4cmrIpsYef7wxsxns+64yoZrp
	 2dvlBsP2/dxOPGwoPj0mhHcVbkA2qsyfrgtWfRjKEcLGuVCa2ajWtUhSApaThE78Ow
	 t7XtH9ox8xnj6h68mdtWAMfcgEzG2plfUg7N6X6A2H3ZGMnaisNPXYkDALpl5IBtDw
	 ykFwLwr/rXBz73+i1ItyyHnkGuhjYKXoYwk8RlaYwXhbwM90A88bfgyMz1eMG6uUsK
	 a6wgZciMHeX9w==
Date: Sun, 13 Dec 2026 03:06:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
 <Michael.Hennerich@analog.com>, <robh@kernel.org>, <krzk+dt@kernel.org>,
 <conor+dt@kernel.org>, <songqiang1304521@gmail.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux@analog.com>
Subject: Re: [PATCH 2/2] iio: adc: ad5940: add driver for AD5940/AD5941
Message-ID: <20261213030624.596d2d39@jic23-hlaptop>
In-Reply-To: <20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
	<20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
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

On Fri, 11 Dec 2026 22:28:12 +0800
John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com> wrote:

> From: Song Qiang <songqiang1304521@gmail.com>
> 
> The AD5940 and AD5941 are high precision, impedance and electrochemical
> analog front ends with a 16-bit ADC and an SPI interface.
> 
> This adds a driver supporting single conversions on the ADC channels
> described in the devicetree. Each channel selects a positive and a
> negative ADC mux input. The conversion-done interrupt is routed to one
> of the AFE GPIOs, selected with interrupt-names, and the ADC is read
> using the reported raw value, offset and scale.
> 
> The AD5940 SPI protocol (set the address, then read or write a 16 or
> 32-bit register) is implemented as a regmap bus. The part is reset with
> the optional reset GPIO and initialized following the datasheet
> sequence. Register access is also available through debugfs.
> 
> Link: https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf
> Signed-off-by: Song Qiang <songqiang1304521@gmail.com>
> [Jem: ported from the 4.14 GSoC branch to current mainline. Fixed the
>  module device table, the IRQ handler, the uninitialized mutex, unchecked
>  and duplicate channel indexes and the offset binary scale. Replaced the
>  custom channel name attribute with the standard IIO channel label.
>  Added a regmap bus, reset GPIO, supplies, AD5941 support and debugfs
>  register access, powered the ADC down on unbind, removed unused
>  definitions and followed the datasheet initialization sequence]
> Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>

Various things inline to add to what Andy called out.

This unfortunately looks like it is from 2019. Needs
some modernisation work.

I only took a fairly quick look as a result.

Thanks

Jonathan

> diff --git a/drivers/iio/adc/ad5940.c b/drivers/iio/adc/ad5940.c
> new file mode 100644
> index 0000000000000..a5cc6e38a647e
> --- /dev/null
> +++ b/drivers/iio/adc/ad5940.c

> +
> +/*
> + * The AD5940 SPI protocol needs a first transfer to set the register address
> + * and a second one, with chip select toggled in between, to access it.
> + */
> +struct ad5940_bus {

Mentioned below. Not sure why this can't go in iio_priv() space.

> +	struct spi_device *spi;
> +	/* DMA safe buffers, accesses are serialized by the regmap lock. */
> +	u8 setaddr[3] __aligned(IIO_DMA_MINALIGN);
> +	u8 wr[5];
> +	u8 rd_cmd[2];
> +	/* Rx buffer in its own cache line, away from the CPU written tx data. */

Say why that is needed. Does the CPU write that data concurrently with
DMA into rd?

> +	u8 rd[4] __aligned(IIO_DMA_MINALIGN);
> +};

> +
> +static const struct regmap_bus ad5940_regmap_bus = {
> +	.write = ad5940_bus_write,
> +	.read = ad5940_bus_read,
> +	.reg_format_endian_default = REGMAP_ENDIAN_BIG,
> +	.val_format_endian_default = REGMAP_ENDIAN_BIG,
> +};
> +
> +static const struct regmap_config ad5940_regmap_config = {
> +	.reg_bits = 16,
> +	.val_bits = 32,
> +	.reg_stride = 4,
> +	.max_register = AD5940_MAX_REGISTER,
> +	.use_single_read = true,
> +	.use_single_write = true,
> +	.cache_type = REGCACHE_NONE,

Why no cache?  If there is a good reason, add a comment.

> +};

> +
> +static int ad5940_read_label(struct iio_dev *indio_dev,
> +			     const struct iio_chan_spec *chan, char *label)
> +{
> +	struct ad5940_state *st = iio_priv(indio_dev);
> +	const char *name = st->channel_config[chan->address].channel_name;
> +
> +	if (name)
> +		return sysfs_emit(label, "%s\n", name);
> +
> +	return sysfs_emit(label, "channel%lu\n", chan->address);
Given example in the dt binding, I'd suggest this can be more useful
than printing the address.  See my comments on that.

> +}

> +
> +static int ad5940_scan_direct(struct ad5940_state *st, u32 mux, int *val)
> +{
> +	unsigned int result;
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret = regmap_update_bits(st->regmap, AD5940_REG_ADCCON,
> +				 AD5940_ADCCON_MUX_MSK, mux);
> +	if (ret < 0)
> +		return ret;
> +
> +	reinit_completion(&st->complete);
> +	ret = regmap_update_bits(st->regmap, AD5940_REG_AFECON,
> +				 AD5940_AFECON_ADCCONV_MSK,
> +				 AD5940_AFECON_ADCCONV_EN);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (!wait_for_completion_timeout(&st->complete,
> +					 msecs_to_jiffies(1000))) {
> +		ad5940_clear_ready(st);
> +		return -ETIMEDOUT;
> +	}
> +
> +	ret = regmap_read(st->regmap, AD5940_REG_ADCDAT, &result);
> +	if (ret < 0)
> +		return ret;
> +
> +	*val = result & 0xffff;

GENMASK()

> +
> +	return 0;
> +}


> +static bool ad5940_in_list(const u8 *list, size_t len, u32 val)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < len; i++)
	for (size_t i = 0;...

> +		if (list[i] == val)
> +			return true;
> +
> +	return false;
> +}

> +
> +static int ad5940_parse_channel_config(struct iio_dev *indio_dev)
> +{
> +	struct ad5940_state *st = iio_priv(indio_dev);
> +	struct device *dev = indio_dev->dev.parent;
> +	struct iio_chan_spec *chan;
> +	unsigned long *seen;
> +	u32 channel, ain[2];
> +	int ret;
> +
> +	st->num_channels = device_get_child_node_count(dev);
> +	if (!st->num_channels)
> +		return dev_err_probe(dev, -ENODEV, "no channel children\n");
> +
> +	chan = devm_kcalloc(dev, st->num_channels, sizeof(*chan), GFP_KERNEL);
> +	if (!chan)
> +		return -ENOMEM;
> +
> +	st->channel_config = devm_kcalloc(dev, st->num_channels,
> +					  sizeof(*st->channel_config),

Similar to comment below. This stuff changed recently.

> +					  GFP_KERNEL);
> +	if (!st->channel_config)
> +		return -ENOMEM;
> +
> +	seen = devm_bitmap_zalloc(dev, st->num_channels, GFP_KERNEL);

Are there a very large number of possible channels?  If not just put
a suitably large bitmap in directly and skip dynamic allocation.

> +	if (!seen)
> +		return -ENOMEM;
> +
> +	indio_dev->channels = chan;
> +	indio_dev->num_channels = st->num_channels;
> +
> +	device_for_each_child_node_scoped(dev, child) {
> +		ret = fwnode_property_read_u32(child, "reg", &channel);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "Missing channel reg property\n");
> +
> +		if (channel >= st->num_channels)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "Invalid channel index %u\n",
> +					     channel);
> +
> +		if (test_and_set_bit(channel, seen))
> +			return dev_err_probe(dev, -EINVAL,
> +					     "Duplicate channel index %u\n",
> +					     channel);
> +
> +		ret = fwnode_property_read_u32_array(child, "diff-channels",
> +						     ain, 2);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "Missing diff-channels property\n");
> +
> +		/* The label is optional, see ad5940_read_label(). */
Use a property present check to see if it is there then you can handle
failure to read a present property nicely rather than ignoring the
return variable. 

The way we do this in IIO has changed over the last few years. We used
to do it in a similar fashion to what you have done here.

> +		fwnode_property_read_string(child, "label",
> +					    &st->channel_config[channel].channel_name);
> +
> +		ret = ad5940_check_channel_indexes(st, dev, ain);
> +		if (ret)
> +			return ret;
> +
> +		st->channel_config[channel].ain = AD5940_CHANNEL_AINP(ain[0]) |
> +						  AD5940_CHANNEL_AINN(ain[1]);
> +
> +		*chan = ad5940_channel_template;
> +		chan->address = channel;
> +		chan->channel = ain[0];
> +		chan->channel2 = ain[1];
> +
> +		chan++;
> +	}
> +
> +	return 0;
> +}

> +
> +static int ad5940_config_int_io(struct ad5940_state *st, u8 int_io)
> +{
> +	int ret = 0;
> +
> +	if (int_io == 3)

I'd use a switch statement with default reporting an error.

> +		ret = regmap_update_bits(st->regmap, AD5940_REG_GP0CON,
> +					 AD5940_GP0CON_3_MSK,
> +					 AD5940_GP0CON_3_INT);
> +	else if (int_io == 6)
> +		ret = regmap_update_bits(st->regmap, AD5940_REG_GP0CON,
> +					 AD5940_GP0CON_6_MSK,
> +					 AD5940_GP0CON_6_INT);
> +	if (ret < 0)
> +		return ret;
> +
> +	return regmap_write(st->regmap, AD5940_REG_GP0OEN, BIT(int_io));
> +}

> +static int ad5940_setup(struct ad5940_state *st, u8 int_io, u32 trig_type)
> +{
> +	struct device *dev = &st->spi->dev;
> +	unsigned int adi_id, chip_id;
> +	int ret;
> +	u8 i;

Why u8 for an index variable?  I was expecting this to be used
in a register or similar so this confused me a bit.

> +
> +	ad5940_hw_reset(st);
> +
> +	/*
> +	 * The AFE may be hibernating and wakes up on bus activity, so the
> +	 * result of the first register access is discarded.
> +	 */
> +	regmap_read(st->regmap, AD5940_AFECON_CHIPID, &chip_id);
> +
> +	for (i = 0; i < ARRAY_SIZE(ad5940_powerup_setting); i++) {
	for (unsigned int i = 0;...
> +		ret = regmap_write(st->regmap, ad5940_powerup_setting[i][0],
> +				   ad5940_powerup_setting[i][1]);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	ret = regmap_read(st->regmap, AD5940_REG_ADIID, &adi_id);
> +	if (ret < 0)
> +		return ret;
> +	if (adi_id != AD5940_ADIID)
> +		return dev_err_probe(dev, -ENXIO,
> +				     "Wrong ADI ID 0x%x\n", adi_id);

Why is this ok to fail on? Is it likely to impact use of
fullback compatibles or would only the CHIPID change?

> +
> +	ret = regmap_read(st->regmap, AD5940_AFECON_CHIPID, &chip_id);
> +	if (ret < 0)
> +		return ret;
> +	/* The chip ID changes with the silicon revision, so only report it. */

You should fail on this anyway due to fallback comptibles in DT.
So perhaps drop the 'so only report it' part.

> +	if (FIELD_GET(AD5940_CHIPID_PARTID_MSK, chip_id) != AD5940_PARTID)
> +		dev_info(dev, "Unexpected chip ID 0x%x\n", chip_id);
> +
> +	ret = ad5940_config_polarity(st, trig_type);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = regmap_write(st->regmap, AD5940_REG_PMBW,
> +			   AD5940_PMBW_LP | AD5940_PMBW_BW250);
> +	if (ret < 0)
regmap calls return 0 or < 0 so
	if (ret)
		return ret;

is always fine and simpler than wondering what positive values are for.

> +		return ret;
> +
> +	ret = ad5940_config_int_io(st, int_io);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = ad5940_clear_ready(st);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = regmap_write(st->regmap, AD5940_REG_INTCSEL0, AD5940_INTC_ADC);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = regmap_update_bits(st->regmap, AD5940_REG_ADCCON,
> +				 AD5940_ADCCON_PGA_MSK, AD5940_ADCCON_PGA_1);
> +	if (ret < 0)
> +		return ret;
> +
> +	return regmap_update_bits(st->regmap, AD5940_REG_AFECON,
> +				  AD5940_AFECON_ADCEN_MSK, AD5940_AFECON_ADCEN);
> +}

> +
> +static int ad5940_probe(struct spi_device *spi)
> +{
> +	struct device *dev = &spi->dev;
> +	struct iio_dev *indio_dev;
> +	struct ad5940_state *st;
> +	struct ad5940_bus *bus;
> +	u32 trig_type;
> +	u32 int_io;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st = iio_priv(indio_dev);
> +	st->info = spi_get_device_match_data(spi);
> +	if (!st->info)
> +		return -ENODEV;
> +
> +	ret = device_property_match_property_string(dev, "interrupt-names",
> +						    ad5940_int_names,
> +						    ARRAY_SIZE(ad5940_int_names));
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret,
> +				     "Missing or invalid interrupt-names\n");

Why not request the interrupt by name?  Usual preference is do that by
trial and error until you find the one you want.

> +
> +	int_io = ad5940_int_io[ret];
> +	if (int_io >= st->info->num_gpios)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "Invalid interrupt output pin %u\n",
> +				     int_io);
> +
> +	st->spi = spi;
> +	mutex_init(&st->lock);

See other recent driver reviews for the line above.

> +	init_completion(&st->complete);
> +
> +	bus = devm_kzalloc(dev, sizeof(*bus), GFP_KERNEL);

Look at the current kernel tree. How this should be done changed
this cycle.  Some drivers crossed with that so may have this
form for now, but everything else was involved in a mass ABI update.

I can't immediately spot why bus isn't in the iio_priv() structure.
Lifetime seems to be much the same.

> +	if (!bus)
> +		return -ENOMEM;
> +
> +	bus->spi = spi;
> +
> +	st->regmap = devm_regmap_init(dev, &ad5940_regmap_bus, bus,
> +				      &ad5940_regmap_config);
> +	if (IS_ERR(st->regmap))
> +		return dev_err_probe(dev, PTR_ERR(st->regmap),
> +				     "Failed to initialize regmap\n");
> +
> +	st->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(st->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> +				     "Failed to get reset GPIO\n");

This has a strong divide into query stuff then use it in setup().
Better to ask for reset only where it is needed and if you don't need
the pointer in st after that, then make it a local variable.
There is a reason few drivers have a copy of the reset_gpio in their
iio_priv() structures.

> +
> +	trig_type = irq_get_trigger_type(spi->irq);
> +	if (trig_type != IRQF_TRIGGER_RISING &&
> +	    trig_type != IRQF_TRIGGER_FALLING)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "Trigger type must be rising or falling\n");

Why?  Add a comment with a spec reference for that.
It's more common to have level only cases due to closing races than
edge only ones.

> +
> +	ret = devm_regulator_get_enable(dev, "avdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable AVDD\n");
> +
> +	/* DVDD must be driven before IOVDD is enabled. */

I'm not actually sure if the bulk regulator framework enforces strict
ordering but if it doesn't might be nice to use that here.

> +	ret = devm_regulator_get_enable(dev, "dvdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable DVDD\n");
> +
> +	ret = devm_regulator_get_enable(dev, "iovdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable IOVDD\n");
> +
> +	indio_dev->name = st->info->name;
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->info = &ad5940_info;
> +
> +	ret = ad5940_parse_channel_config(indio_dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = ad5940_setup(st, int_io, trig_type);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(dev, ad5940_power_down, st);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_request_threaded_irq(dev, spi->irq, NULL,
> +					ad5940_irq_handler,
> +					trig_type | IRQF_ONESHOT,
> +					dev_name(dev), st);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "Failed to request IRQ\n");

See Andy's comment. Basically print not needed, but make sure you
understand why and whether that is true of other error messages
in the driver.

> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}


