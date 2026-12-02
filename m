Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213843;
	b=2G2TZKcASkJRVaMnv3ULIA6+oIBFZZ7KP8e4j4VRL7bc2tiUZJmD9jMN0LvBy9HMOur3
	 samxrAao1Pw0tBKrKeGQmsDixM8b3nd92dG3uvbc+TGAMxmxriO3nW2M7BObusq2NVyna
	 DpSEeXUMYHN71T+6rW10tgIa2gCarK0cOqX1gJxFecSWdlhfL/kCP45n1OHOsRu29YPV1
	 gICk70WeIncygao3lDBUsJZVVrQon2hxtqRTFrnyAzsrQSDAGZlWRGaaeF/LG6m+yGdgl
	 F8d1SnqBgulD4zoTp2vW5h0WD1biScDNSl2bdd8yICvCujY7sd0qI8fyvvxs3k80jew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213843;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cihWBOVQvia94Fh43Q+R5gtP9SvILjqA8fAE39RXk34=;
	b=CLR8odCxDy6aYiyTB9Jm39XGSA2uNhYKmZX/hezsveokr67SQpb6+dJmz80oB5HBorH0
	 F7b15z5uKfE6xO8Q/6O04Q8QRnVZC7yUE6wMv4iTyGCLcCnZhX74RQipVuBBz4bgaSoZr
	 4F40D9E6qqPK4igDFiEkiXmHV0FsO9ED19dl0JqemHWi+vHvbkNgEtYH7dRQjJGxsZolQ
	 WUmqQES5NBzA5DxGc0W7WaTkqnAtz7T+smRKniLGqELH2qmqDxluNywSD7oWBusr9iJwf
	 Vf4XUMAaP4fUULhI2vWDGx82xVGaCjpCEtukVuOxxjkxg17RNt9s1u/djndWA0G5+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KplzmQTy;
	arc=none smtp.remote-ip=91.218.175.47
Received: from mta0.migadu.com (out-47.mta0.migadu.com [91.218.175.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE8A606A33B
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 12:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE8A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KplzmQTy
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VTQF9BHcNjkjCXJArmQUQAIMvCIARatapldueyPcrWs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796213836; v=1; x=1796818636;
 b=KplzmQTyYBSbqb41aEyy1vwc05OlI/q53IWf9Ccs7a7s5TXrRgNhjkzpFTWaI0ou2zY5liox
 2a8HE5r1R2HvEEmK69xdsDcyFZI5TlYmWSlecZE6NP8ln4TQNMzV5gx+25TrL9sEQJPWn3tx8Qy
 JNmWwn7UIrObRciF3iMn1+7o=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f3e34fdf09026901;
	Wed, 02 Dec 2026 12:17:16 +0000
X-Mizu-Trace-ID: f3e34fdf09026901
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 12:17:06 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH 2/2] iio: chemical: acd10: Add driver for ACD10 CO2 sensor
Message-ID: <20261202121706.GA698171@u5ce4748bae3b54.ant.amazon.com>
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
In-Reply-To: <20261122192823.6a3430e6@jic23-hlaptop>

On Sun, Nov 22, 2026 at 07:31:55PM +0000, Jonathan Cameron wrote:
> On Sun, 22 Nov 2026 06:32:46 +0000
> Akhilesh Patil <akhilesh.patil@linux.dev> wrote:
> 
> > Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> > Use serdev interface to communicate with sensor over UART.
> > Implement read co2, get software revision, get instrument number
> > commands.
> > 
> > Tested on TI am62x sk board on UART5 with 1200 baud rate.
> > 
> > Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> 
> A few things from sashiko. I didn't look at whether they were correct or not
> https://sashiko.dev/#/patchset/cover.1795326744.git.akhilesh.patil%40linux.dev

My judgement on AI review: There are 3 issues flagged. 

1) Buffer overflow and race -->  overstated and very less likely

Sashiko: Can a late UART response after a signal-interrupted or 
timed-out read race with the next transfer and overflow 
drv_state->buf[16]?

It is possible but very less likely according to me.

I have intentionally kept Rx design less complex.
Sensor does not send data on its own, every response is sent upon 
receiving command. stray bytes are less likely.

Aborted transfers, or stray bytes, even if occurs in rare cases, will 
cleanly reset during next read.

I have added bound check on buf_idx in v2, just to be memory safe if 
this by any chance happens in rarest of the rare case.

2) Missing regulator support in driver --> applicable

I use fixed 5v supply for sensor on my board, so regulator support is 
not needed, I have kept that property not mandatory in DT bindings.
But there is no harm adding devm_regulator_get_enabled() to support 
driver for boards with power controlled over regulator. Added this in v2 
patch.


3) Missing MODULE_DEVICE_TABLE() --> applicable

MODULE_DEVICE_TABLE(of, acd10_of_match_table) was indeed missing in the
driver. Without this, this breaks loadable module. Hence, Added that in 
v2.  I usually test with statically built module, hence missed this in 
v1.

> 
> Some other comments below.  Given this is a new driver, give it about a week
> before sending v2 to allow others time to review.

ACK.

Thanks for the review, I am publishing v2 series addressing the review 
comments.

Regards,

Akhilesh

> 
> Thanks,
> 
> Jonathan
> 
> > diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> > new file mode 100644
> > index 000000000000..b92f01e7bf4a
> > --- /dev/null
> > +++ b/drivers/iio/chemical/acd10.c
> > @@ -0,0 +1,365 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * ACD10 CO2 gas sensor driver
> > + *
> > + * Copyright (c) 2026 Akhilesh Patil <akhilesh.patil@linux.dev>
> > + *
> > + * Datasheet:
> > + * https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> > + *
> > + * TODO additional features:
> > + *	1) single-point calibration feature.
> > + *	2) Sensor preheat wait feature.
> > + */
> > +
> > +#include <linux/array_size.h>
> > +#include <linux/bits.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/completion.h>
> > +#include <linux/dev_printk.h>
> > +#include <linux/device.h>
> 
> I haven't checked for things actually in device.h but make
> sure this shouldn't be replaced with more specific headers.

Dropped device.h. This driver does not need anything extra from it.

> 
> > +#include <linux/errno.h>
> > +#include <linux/iio/iio.h>
> > +#include <linux/iio/types.h>
> > +#include <linux/jiffies.h>
> > +#include <linux/mod_devicetable.h>
> 
> Not needed any more unless something is wrong in the serdev
> header. These are now assumed to always come from the bus header.

bus header linux/serdev.h does not include this.
I think we need to keep mod_devicetable.h here, otherwise build breaks.

> 
> > +#include <linux/module.h>
> > +#include <linux/mutex.h>
> > +#include <linux/serdev.h>
> > +#include <linux/string.h>
> > +#include <linux/types.h>
> > +#include <linux/unaligned.h>
> 
> > +
> > +enum acd10_cmds {
> > +	ACD10_CMD_READ_CO2 = 0,
> 
> Where they line up with values on the datasheet, I would always
> specify them all. Doesn't matter so much when there are only 4
> but for large lists it saves on a lot of counting!

This enum is used for indexing into cmd_info[] array to get metadata
for commands such as command_code, frame lengths which actually come
from datasheet. I used enum here for better readability while calling
acd10_serdev_transfer(indio_dev, ACD10_CMD_READ_CO2), also debugger can
recognize them as compared to using macros.

Sure. I will specify all of them explicitly here as list is small.

> 
> > +	ACD10_CMD_CAL,
> > +	ACD10_CMD_READ_SWREV,
> > +	ACD10_CMD_READ_INS_NUM,
> > +};
> > +
> > +struct acd10_cmd_info {
> > +	u8 cmd_code;
> > +	u8 tx_frame_len;
> > +	u8 tx_data_len;
> > +	u8 rx_frame_len;
> > +};
> 
> 
> > +
> > +/*
> > + * Do transfer based on command and fill drv_state->buf with received data.
> > + * Caller of this function should use mutex drv_state->lock.
> 
> __must_hold() markings can change that documentation to something enforced
> but the static analysis tools.

Okay. I use GCC, but I got to know with LLVM it can help fix locking at 
compile time. So, added __must_hold() and did quick compile check with 
LLVM, this will also need taking lock in get sw rev and instrument num 
functions. Locks are not needed there as they are only called during 
probe, but no harm adding it, hence added lock there as well. Added 
entry in Makefile also.

drivers/iio/chemical/acd10.c:184:8: warning: calling function 
'acd10_serdev_transfer' requires holding mutex
      'iio_priv(indio_dev).lock' exclusively [-Wthread-safety-analysis]
        184 |         ret = acd10_serdev_transfer(indio_dev, drv_state, 
        ACD10_CMD_READ_SWREV);
              |               ^

> 
> > + */
> > +static int acd10_serdev_transfer(struct iio_dev *indio_dev, enum acd10_cmds cmd)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	struct serdev_device *serdev = drv_state->serdev;
> > +	struct device *dev = &indio_dev->dev;
> > +	int ret;
> > +
> > +	/* Prepare transmit buffer along with checksum */
> > +	drv_state->buf[0] = ACD10_FRAME_START;
> > +	drv_state->buf[1] = ACD10_FRAME_FIXED_CODE;
> > +	drv_state->buf[ACD10_FRAME_DATA_LEN_IDX] = cmd_info[cmd].tx_data_len;
> 
> Why do these two get IDX defines whils previous do not?

Fixed.
Defined and used ACD10_FRAME_START_IDX and ACD10_FRAME_FIXED_CODE_IDX 
wherever applicable.

> 
> > +	drv_state->buf[ACD10_FRAME_CMD_CODE_IDX] = cmd_info[cmd].cmd_code;
> > +	drv_state->buf[cmd_info[cmd].tx_frame_len - 1] =
> > +		acd10_get_checksum(drv_state->buf, cmd_info[cmd].tx_frame_len);
> 
> Are there even any entries between this and the previous?  I would kind of
> expect to see some zeroing of those prior to CRC given the code here.
> If there aren't what is tx_frame_len for?

For 3 commands which are implemented in this series (tx_frame_len = 5), 
there are no data entries. CRC is followed right after CMD_CODE.

Only for calibration command (tx_frame_len = 7), there should be 2 data 
bytes before CRC. This will be filled by the caller of 
acd10_serdev_transfer() OR can be handled specially for calibration 
command here itself. For now, I have kept CMD_CAL out of scope of this 
series.

tx_frame_len is total # of bytes in tx command which is 5 for 3 commands 
and 7 only for calibration command.

> 
> 
> > +	drv_state->buf_idx = 0;
> > +	drv_state->rx_expected_len = cmd_info[cmd].rx_frame_len;
> > +	reinit_completion(&drv_state->buf_ready);
> > +
> > +	/* Transmit the buffer over serdev */
> > +	ret = serdev_device_write(serdev, drv_state->buf, cmd_info[cmd].tx_frame_len,
> > +				  ACD10_SERDEV_TIMEOUT);
> > +	if (ret < 0)
> > +		return ret;
> > +	if (ret != cmd_info[cmd].tx_frame_len)
> > +		return -EIO;
> > +
> > +	/* Read the received bytes in buffer */
> > +	ret = wait_for_completion_interruptible_timeout(&drv_state->buf_ready,
> > +							ACD10_SERDEV_TIMEOUT);
> > +	if (ret < 0)
> > +		return ret;
> > +	if (!ret)
> > +		return -ETIMEDOUT;
> > +
> > +	/* validate frame header */
> > +	if (drv_state->buf[0] != ACD10_FRAME_START ||
> > +	    drv_state->buf[1] != ACD10_FRAME_FIXED_CODE) {
> > +		dev_err(dev, "RX frame invalid\n");
> > +		return -EIO;
> > +	}
> > +
> > +	/* Maximum data len can be max 11 */
> > +	if (drv_state->buf[ACD10_FRAME_DATA_LEN_IDX] > ACD10_FRAME_DATA_LEN_MAX)
> > +		return -EIO;
> > +
> > +	/* Validate command echo */
> > +	if (drv_state->buf[ACD10_FRAME_CMD_CODE_IDX] != cmd_info[cmd].cmd_code)
> > +		return -EIO;
> > +
> > +	/* Validate checksum */
> 
> That's fairly obvious from the code.  Keep comment for where they add
> value over what can be seen without.  Same applies to at least some of the ones above.

ACK. Removed obvious comments. 

> 
> > +	if (drv_state->buf[cmd_info[cmd].rx_frame_len - 1] !=
> > +	    acd10_get_checksum(drv_state->buf, cmd_info[cmd].rx_frame_len)) {
> > +		dev_err(dev, "Checksum error\n");
> > +		return -EIO;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static int acd10_get_sw_rev(struct iio_dev *indio_dev)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	struct device *dev = &indio_dev->dev;
> > +	int ret;
> > +
> > +	ret = acd10_serdev_transfer(indio_dev, ACD10_CMD_READ_SWREV);
> > +	if (ret)
> > +		return ret;
> > +
> > +	memcpy(drv_state->sw_rev, &drv_state->buf[ACD10_FRAME_DATA_START], 10);
> > +	drv_state->sw_rev[10] = '\0';
> > +
> > +	dev_info(dev, "Software revision: %s\n", drv_state->sw_rev);
> 
> dev_dbg() probably.  
> 
> We tend to not print this stuff by default as it leads to ever more bloated
> kernel logs.
> 

Agree. Used dev_dbg()

> > +
> > +	return 0;
> > +}
> > +
> > +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	struct device *dev = &indio_dev->dev;
> > +	int ret;
> > +
> > +	ret = acd10_serdev_transfer(indio_dev, ACD10_CMD_READ_INS_NUM);
> > +	if (ret)
> > +		return ret;
> > +
> > +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START], 10);
> > +	drv_state->inst_num[10] = '\0';
> > +
> > +	dev_info(dev, "Instrument number: %s\n", drv_state->inst_num);
> 
> Noisy.  I'm not sure what this is. Can it map to serial_number which is
> standard ABI?
> 

Used dev_dbg() here.

This is 10 bytes ASCII code per device. Yes, this can be mapped to IIO 
standard ABI serialnumber. Added this in v2.

My main intent of getting and printing software version and instrument 
number here is to sanity check communication with the device before 
probe is marked success. As device supports commands to get these 
values, I thought to implement it along with core raw read
function.

On my device it comes: 

# cat /sys/bus/iio/devices/iio:device0/serialnumber
0188152356

> > +
> > +	return 0;
> > +}
> 
> > +static int acd10_read_raw(struct iio_dev *indio_dev,
> > +			  struct iio_chan_spec const *chan,
> > +			  int *val, int *val2, long mask)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	int ret;
> > +
> > +	switch (mask) {
> > +	case IIO_CHAN_INFO_RAW:
> > +
> > +		/* Read CO2 sensor value*/
> > +		scoped_guard(mutex, &drv_state->lock) {
> Preference where it is applicable is to use scope definition for case blocks that
> need a guard.
> 	case IIO_CHAN_INFO_RAW: {
> 		int ret;
> 
> 		guard(mutex)(&drv_state->lock);
> 
> 		ret = acd10_serdev_transfer(indio_dev, ACD10_CMD_READ_CO2);
> 		if (ret)
> 			return ret;
> 
> 		*val = get_unaligned_be16(&drv_state->buf[ACD10_FRAME_DATA_START]);
> 
> 		return IIO_VAL_INT;
> 	}
> 
> Mostly because it remove unnecessary indent.

Sure. Used guard() instead of scoped_guard() for mutex here to improve 
on indentation. No functional impact.

>  
> > +			ret = acd10_serdev_transfer(indio_dev, ACD10_CMD_READ_CO2);
> > +			if (ret)
> > +				return ret;
> > +
> > +			*val = get_unaligned_be16(&drv_state->buf[ACD10_FRAME_DATA_START]);
> > +		}
> > +
> > +		return IIO_VAL_INT;
> > +
> > +	case IIO_CHAN_INFO_SCALE:
> > +		*val = 0;
> > +		*val2 = 100;
> > +		return IIO_VAL_INT_PLUS_MICRO;
> > +
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +}
> 
> > +
> > +static int acd10_probe(struct serdev_device *serdev)
> > +{
> > +	int ret;
> 
> Where ordering isn't required due to dependencies mild preference for
> reverse xmas tree.

Fixed.
Ordered as per reverse xmas tree for probe function.
Checked other functions in the driver - others already in order.

> 
> > +	struct device *dev = &serdev->dev;
> > +	struct iio_dev *indio_dev;
> > +	struct acd10_state *drv_state;
> > +	unsigned int baudrate;
> > +
> > +	indio_dev = devm_iio_device_alloc(dev, sizeof(struct acd10_state));
> 
> sizeof(*drv_state)

Fixed.

> 
> > +	if (!indio_dev)
> > +		return -ENOMEM;
> > +
> > +	indio_dev->name = "acd10";
> > +	indio_dev->channels = acd10_channels;
> > +	indio_dev->num_channels = ARRAY_SIZE(acd10_channels);
> > +	indio_dev->info = &acd10_info;
> > +
> > +	serdev_device_set_drvdata(serdev, indio_dev);
> > +
> > +	drv_state = iio_priv(indio_dev);
> > +	drv_state->serdev = serdev;
> > +
> > +	init_completion(&drv_state->buf_ready);
> > +	ret = devm_mutex_init(dev, &drv_state->lock);
> > +	if (ret)
> > +		return ret;
> > +
> > +	serdev_device_set_client_ops(serdev, &acd10_ser_ops);
> > +	ret = devm_serdev_device_open(dev, serdev);
> > +	if (ret) {
> > +		dev_err(dev, "ACD10: serial device open failed\n");
> > +		return ret;
> 		return dev_err_probe(dev, ret, ...
> 
> It's both shorter and saves any effort by reviewer to figure
> out if deferral is possible on a given call.  Use this for every
> error print in probe + any in functions only called from probe.

ACK. Used dev_err_probe() for devm_serdev_device_open() and 
_set_baudrate() during probe. In our case although at both places 
deferral is not possible, but yes, it improves readability and compacts 
code.

> 
> > +	}
> > +
> > +	baudrate = serdev_device_set_baudrate(serdev, ACD10_SERIAL_BAUDRATE);
> > +	dev_info(dev, "baud rate set to: %u\n", baudrate);
> 
> Too noisy for a production driver.  dev_dbg() or drop it entirely.

ACK. Used dev_dbg()

> 
> > +	if (baudrate != ACD10_SERIAL_BAUDRATE) {
> > +		dev_err(dev, "baud rate expected: %u, got: %u\n",
> > +			ACD10_SERIAL_BAUDRATE, baudrate);
> > +		return -EIO;
> > +	}
> > +	serdev_device_set_flow_control(serdev, false);
> > +	ret = serdev_device_set_parity(serdev, SERDEV_PARITY_NONE);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = acd10_get_sw_rev(indio_dev);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = acd10_get_instrument_num(indio_dev);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = devm_iio_device_register(dev, indio_dev);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return 0;
> 
> 	return devm_iio_device_register();

Fixed.

> 
> > +}
> 
> 
