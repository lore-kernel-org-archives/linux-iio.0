Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524647;
	b=i6ZMylac+3RWbwJ/l96SxDSs6Ouq/89kLv82gKFd+/CJCl1dNMMBn0SnKSThxlaAWmyJ
	 XCYjPhqmgTTEZrH5S6TYTvRiHUVDLzJJP+NFLggSYnF4/RbFxYIWUptq4BPnBztut7JBf
	 VUTpRLGfoFzkn1BilzXnqXVKbmx3ApMpSX7hkiBAbYMTEpc1H0QAaPvJD0LEV04iqp6NG
	 prbn5HhF5mlx6hr416fRICf7k7sZMh20xNwoJtJKywOuvxxvbgdljRXJRG4m9aW0v3xUj
	 ixqVWq+uJDpuSDqQBrC0U/cl8S5Z+diqG9O4Gk1Wk8GfAqbhQSHy7b7jVD5TSa2QG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=A3u0XjvW6ysz/j7wkVisXBeTG1FUDpo4+1/3QXqCaL0=;
	b=18xrDSjAiYTpbsMt40UsAJEpQ6MF8w6QNGE4u9nCipJdLSV4OUvnp5T9VpdfYOAMr5iC
	 d5zwI7EybvJ2IXqFyHKqRgh+ZntFmv2sqQZleOzCXMrERIfpGnUAbEOWDk48WxtZwC+Fo
	 u23WUVcGUxUCcS+1abO8g+RpxEjcpgqLdaV0s44nT3LS3J0ts+zR5WdWdHaSk7Cxc5M/4
	 zWPYsW+7FGIn+516c6oUt9aCWSS6fFbQQ70jVgRtNBCYT80hVooCHJmAXEaL6oa3F4qHB
	 rsYLhFAYKnmbug9qzXSYRU0HlaTwe9V9e+SN1rKFWdtA0HbCVoTh0Ki+7SDA1SQfDBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FMuRGBRx;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA9D606A31D;
	Thu, 17 Dec 2026 16:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FMuRGBRx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797524647; x=1829060647;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OGdVGSRhc/AvEnHgOeQrYtNYNO+2R7zLrx1YsUvvqL8=;
  b=FMuRGBRxQglBe30BrpPLchUq+jsULpYnQB+ThkYah8VcKv2H9ZmsfI68
   4rpUslexf7pbJd4ACEjoRsmQkPFdVtKxgCbnMvPqWDkuGaEY/yg1p3pj0
   FdpkBjYBRdDRGXNCOmZidRL7CZTrt4UfZb0Fra1+j3TjsvPiqsM6cXrXG
   ERLps6C8zvzNe5iyuHPkwQvDlVIH/QormG+Tbi28oa0osx5KZKqW4LHMx
   v8P8gkJMP9JJONUd9JeJsPhx7ZKoDMrv3VTGL0b9FtzTEph/PG94gBkio
   Wa01hnm0VGfGV7ctEbFFMwpl5aP5v63fLnvgvmgFACY9u59OzZFJ2PCUX
   g==;
X-CSE-ConnectionGUID: XlI4gfY6SzOhrP6/tkK4lg==
X-CSE-MsgGUID: Jt/O7vrkT4uz5rLd9mZlYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1416589"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1416589"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:24:06 -0800
X-CSE-ConnectionGUID: H7/T4BpFR7+lOoRNDq2eSg==
X-CSE-MsgGUID: 5J0mct6bSnCBu3MaLiPq4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17711827"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:24:02 -0800
Date: Thu, 17 Dec 2026 18:24:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <ayQMoO_tAeqsy_HG@ashevche-desk.local>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 04:30:18AM +0000, Akhilesh Patil wrote:
> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.
> 
> Tested on TI am62x sk board on UART5 with 1200 baud rate.

...

> +CONTEXT_ANALYSIS_acd10.o := y

Why?

...

> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/completion.h>
> +#include <linux/dev_printk.h>
> +#include <linux/errno.h>

> +#include <linux/iio/iio.h>
> +#include <linux/iio/sysfs.h>

Move it to a group...

> +#include <linux/jiffies.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/serdev.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +

...somewhere here.

> +#define ACD10_SERIAL_BAUDRATE		1200
> +#define ACD10_SERDEV_TIMEOUT		msecs_to_jiffies(500)

...

> +struct acd10_state {
> +	struct serdev_device *serdev;
> +
> +	/* Lock to acquire during CMD/RESP sequence */
> +	struct mutex lock;
> +	struct completion buf_ready;
> +
> +	/* Single buffer to hold tx and rx data */
> +	u8 buf[16];
> +	u8 buf_idx;
> +	u8 rx_expected_len;
> +
> +	u8 inst_num[10];

__nonstring

> +};

...

> +static const struct acd10_cmd_info cmd_info[] = {
> +	[ACD10_CMD_READ_CO2] = {
> +		.cmd_code = 0x01,
> +		.tx_frame_len = 5,
> +		.tx_data_len = 0,
> +		.rx_frame_len = 9,
> +	},
> +
> +	[ACD10_CMD_CAL] = {
> +		.cmd_code = 0x03,
> +		.tx_frame_len = 7,
> +		.tx_data_len = 2,
> +		.rx_frame_len = 5,
> +	},
> +
> +	[ACD10_CMD_READ_SWREV] = {
> +		.cmd_code = 0x1E,
> +		.tx_frame_len = 5,
> +		.tx_data_len = 0,
> +		/*
> +		 * Note: datasheet says sw rev response is D1-D11 with D11 reserved.

SW rev

or even

SWREV

(assuming this is the acronym used in the datasheet for this register).

> +		 * However, sensor actually sends only D1-D10 (10 bytes).
> +		 * Hence, rx_frame_len is 15 and not 16.
> +		 */
> +		.rx_frame_len = 15,
> +	},
> +
> +	[ACD10_CMD_READ_INS_NUM] = {
> +		.cmd_code = 0x1F,
> +		.tx_frame_len = 5,
> +		.tx_data_len = 0,
> +		.rx_frame_len = 15,
> +	}
> +};

...

> +	drv_state->buf[ACD10_FRAME_START_IDX] = ACD10_FRAME_START;

Be consistent and do *not* rush. I already commented on previous version which
is not addressed here. Wait at minimum 24h for the simple changes and a few
days like for this. I would *not* expect to see any new version before Monday.

...

> +static size_t acd10_receive_buf(struct serdev_device *serdev,
> +				const u8 *data, size_t len)
> +{
> +	struct iio_dev *indio_dev = serdev_device_get_drvdata(serdev);
> +	struct acd10_state *acd10 = iio_priv(indio_dev);
> +	size_t consume;
> +
> +	consume = min3(len, acd10->rx_expected_len, sizeof(acd10->buf) - acd10->buf_idx);

This requires minmax.h.

> +	for (unsigned int i = 0; i < consume; i++)
> +		acd10->buf[acd10->buf_idx++] = data[i];
> +
> +	acd10->rx_expected_len -= consume;
> +
> +	if (acd10->rx_expected_len == 0) {
> +		acd10->buf_idx = 0;
> +		complete(&acd10->buf_ready);
> +	}
> +
> +	return len;
> +}

...

> +	baudrate = serdev_device_set_baudrate(serdev, ACD10_SERIAL_BAUDRATE);

> +	dev_dbg(dev, "baud rate set to: %u\n", baudrate);

Do we really need this? The below check and error message already enough to
tell the same information (just needs to be deducted from: driver probed
successfully, driver didn't spill the below error message).

> +	if (baudrate != ACD10_SERIAL_BAUDRATE)
> +		return dev_err_probe(dev, -EIO, "baud rate expected: %u, got: %u\n",
> +				     ACD10_SERIAL_BAUDRATE, baudrate);

-- 
With Best Regards,
Andy Shevchenko


