Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479270;
	b=bPjaIDj1DmYkIybwEtLZs0cMDyooD8H5cF6uGmPh41CcSx7yDnhcgL9LJs6MRtE3BixB
	 JH9r6NQlKLNQ4V4ViTwmC0ll+wfi48xinsidIPjkCo5y1mcostOiEARm85RO276R/EyAM
	 UGi+5VbrPvin6FgUuOTTcMlZ/b76QTrSPQS4HL/OkLvc6QybBO5FpOKFQ7qH+6Lv9YlNj
	 +Tx8Sr6EO6oATKT/jFfMOyf9yHZQHmB0j78sOkHzt1RadMqEAf1RKH7HP8Ks8c8ScIaLA
	 RS0hnKTNT5WPnthvHPU8WDGdylsQvNuMr4pKr3L6Wi1kpllG1WxP4a1RlB8RxgLCCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479270;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/UbO6iHj+Q6WY03svd0j+iDS48vI/XVLxt66aoco910=;
	b=pyQ7Qhpa58JTKgcPcnvlFglnRCGubK5zjgHY06+7R8Ll9mSRPmO1Pr/A3KTVmD8DR1md
	 II44io49QoZbXhTVebVVflV1Tomi/sZTdu8OqzplGtUlh2/YUlpjatiCxdRx+kOayQ8iv
	 c+LWjJIC8l8kA/yTg524Un7mgbpYjBtU62B5PC0sl+3sw+BvUzBwxMCfp44dt6Aaz13a6
	 SAOXApM94b0uaGbQtWy+1+RGwt+qPOd3vwYzsRBadVXgplCjSWysV7376ilSie/Lj3p9b
	 NSIDN2r52Gg+3aY65xOzzueb/Quwe7bde0XexsibvIMz3Uy584+E2Sg1o6fbD1gJ3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jxRPRhlw;
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86845606A32A
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 03:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86845606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jxRPRhlw
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4Ems78FtN/lQWEWbRhOBHegx1ipJ1niNkMxpyiDR+DQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797479267; v=1; x=1798084067;
 b=jxRPRhlwWd/nXGDt74mFnww+JZhU1JqVkPJmGe1yAAZfFAS0MtHHGDsDuWP7BR6EmEn6Cz3g
 erU2HUP3SzELxCKV7HeDJ9ck/Om+tuCVcA2peLXWqD1M+5T8fBFAxpOK8hgTwL+wge+J05oSPkA
 RqcWpRcCUWSPs3RiIb9Tgvy8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1b64832c5df7cb00;
	Thu, 17 Dec 2026 03:47:47 +0000
X-Mizu-Trace-ID: 1b64832c5df7cb00
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 03:47:38 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261217034738.GB2022537@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
 <axwoSf5fnPYJHDlm@ashevche-desk.local>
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
In-Reply-To: <axwoSf5fnPYJHDlm@ashevche-desk.local>

On Fri, Dec 11, 2026 at 06:43:53PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:
> > Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> > Use serdev interface to communicate with sensor over UART.
> > Implement read co2, get software revision, get instrument number
> > commands.

Hi Andy,
Thanks for spending time reviewing this series.
Addressed these comments with best of my understanding and posting v4.

> 
> ...
> 
> > +config ACD10
> > +	tristate "Aosong ACD10 CO2 gas sensor"
> 
> Make this text to be the same with top comment in the driver and MODULE_DESCRIPTION().

Sure.

Using "Aosong ACD10 CO2 gas sensor driver" here as well as in 
MODULE_DESCRIPTION() and in comment on top of the driver.

> 
> > +	depends on SERIAL_DEV_BUS
> > +	help
> > +	  Say Y here to build Aosong ASAIR ACD10 CO2 (carbon dioxide)
> > +	  sensor driver.
> > +
> > +	  To compile this ACD10 driver as a loadable kernel module,
> > +	  choose M here: the module will be called acd10
> 
> ...
> 
> > +#include <linux/array_size.h>
> > +#include <linux/bits.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/completion.h>
> > +#include <linux/dev_printk.h>
> > +#include <linux/errno.h>
> 
> > +#include <linux/iio/iio.h>
> > +#include <linux/iio/sysfs.h>
> 
> > +#include <linux/iio/types.h>
> 
> No need, iio.h guarantees that.

OK. Removed iio/types.h

> 
> 
> > +#include <linux/jiffies.h>
> > +#include <linux/module.h>
> > +#include <linux/mutex.h>
> > +#include <linux/regulator/consumer.h>
> > +#include <linux/serdev.h>
> > +#include <linux/string.h>
> > +#include <linux/sysfs.h>
> > +#include <linux/types.h>
> > +#include <linux/unaligned.h>
> 
> ...
> 
> > +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	struct device *dev = &indio_dev->dev;
> > +	int ret;
> > +
> > +	guard(mutex)(&drv_state->lock);
> > +
> > +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
> > +	if (ret)
> > +		return ret;
> 
> > +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> > +	drv_state->inst_num[10] = '\0';
> > +
> > +	dev_dbg(dev, "Instrument number: %s\n", drv_state->inst_num);
> 
> As Jonathan already pointed out, use %.10s.

Used "%.*s" 

> 
> > +	return 0;
> > +}
> 
> ...
> 
> > +static size_t acd10_receive_buf(struct serdev_device *serdev,
> > +				const u8 *data, size_t len)
> > +{
> > +	struct iio_dev *indio_dev = serdev_device_get_drvdata(serdev);
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> 
> You may make this shorter by calling it simply acd10.

OK. Changed drv_state --> acd10 variable naming in this function.

> 
> > +	size_t consume = len;
> 
> Don't assign variables here that may be altered later on.

ACK.

> 
> > +	int i = 0;
> 
> Why signed? Also it can be gotten rid of.

Nothing specific, just needed a iterator variable.
Anyways, I am now using snipper suggested by you.

> 
> > +	while (drv_state->rx_expected_len && consume > 0 &&
> > +	       drv_state->buf_idx < sizeof(drv_state->buf)) {
> > +		drv_state->buf[drv_state->buf_idx++] = data[i++];
> > +		consume -= 1;
> > +		drv_state->rx_expected_len -= 1;
> > +	}
> 
> 	consume = min3(len, acd10->rx_expected_len, sizeof(acd10->buf) - acd10->buf_idx);
> 	for (unsigned int i = 0; i < consume; i++)
> 		acd10->buf[acd10->buf_idx++] = data[i];
> 
> 	acd10->rx_expected_len -= consume;
> 

Thanks. This looks clean and simplified now.
Improved this section of the code as per this snippet.

> > +	if (drv_state->rx_expected_len == 0) {
> > +		drv_state->buf_idx = 0;
> > +		complete(&drv_state->buf_ready);
> > +	}
> > +
> > +	return len;
> > +}
> 
> ...
> 
> > +	init_completion(&drv_state->buf_ready);
> 
> + blank line.

Fixed.

> 
> > +	ret = devm_mutex_init(dev, &drv_state->lock);
> > +	if (ret)
> > +		return ret;
> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 
