Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007449;
	b=y/VhnfN3rFtpaIeZYhna54nHLAYV9vxYSTcm4aGzIE4hr/uK1KLTWhDfj3g9rFEzfyi4
	 fJ9JPyRLAzzrepkfeFLTg9xJQvpqD0r2YVeerabiATD/JAfYdRK7gwX9nM8ddK+SoB1PT
	 5IRHSkHaRX77YGnIkge52tZT5pzk0pS+duRSER1lpuBYht4N2cC72BmV2N94z7EHsaMyr
	 OIHcRnRSdbVvTdnTRPHMAun66KmUIUoxhGjoLZXNJupV6XAHCqXVT/xEUciaGpmQWvi5e
	 08JQ1L3qSDqCd/QZzY6+nueNO/WFnIi4IrSvVlGTwIf5YGo7v8gGMuJUKPxPQIpFBQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=J8oM8jKKNqDcAmr24CBwyD6MXz3+C6vV3zs6cPU7N6Y=;
	b=WrYtMqv7URGlSy/2xlSdjq5x7FTExly0oKfSXpWKvmKejTQ4S1ZVrtZ/21R+mVSdg2RQ
	 Kga8NK5D+p+k1J5AsHdQ9LocZYlg8RxX+hctXh+CK3Nffk+UWSsA+XucRHxXYtKMQvcJd
	 ijToZ10Ea9ASddp0LrnCLenanW7VBnhrOW5RTQJ6C6IxxbOtN6eBdkywyVkl3Dl/mhFNx
	 ZEmuuELcA59o8EvQYUkhpveSC4dXFhq5Z3vqD9XPGsBD1CjxuT2AMom51Awe3QRvrKsNZ
	 oc/G4e4OD4CRVbG/FWlCzc4L1khrAGr/TRF5S//YUaKyj/x+p6qNa9zesr7QDuwPI/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SBRoiVDe;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105E9606A31A;
	Fri, 11 Dec 2026 16:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SBRoiVDe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797007448; x=1828543448;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=J8oM8jKKNqDcAmr24CBwyD6MXz3+C6vV3zs6cPU7N6Y=;
  b=SBRoiVDei1qmYlFbKHWfr7SOsgQCwm0p0m9QbFRpyV5GMpzSLroWwkRj
   IVWTBoa/VqTbxwt8pmicWnd5ETAdZjzz+EOl1GzOi9U975zY0gjVYWD4g
   QnQKDu6b+SAWF0l+ppy+yx29hvFsCgIdStUpUDXgKkAfojLuBXlAtjoK9
   KsybWNp3fT1y+fT/ERC+XbdJcqnH2howm14hvWV+dyiVd0D7Zeew3Wxah
   +ygnzroqPCnnEgjq87/BG9j3RZkLvepT+Q8721piNrDV3gwyiQAsZfQ2r
   bx+zfn/+vlmr9Qlu9yA48c7iEw9dt7AuNQ9ccSnRM6S37Gjc8wpEWciY1
   w==;
X-CSE-ConnectionGUID: WnPaqsyYRhWN8jMdnE21vw==
X-CSE-MsgGUID: mljQakTuSUGhjCzFgM6mcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6037107"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6037107"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:44:00 -0800
X-CSE-ConnectionGUID: MIubiBW6QzaTyT0YaKzlKg==
X-CSE-MsgGUID: NkfHDOZeRimOA5/MsMyECQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17552078"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:43:57 -0800
Date: Fri, 11 Dec 2026 18:43:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <axwoSf5fnPYJHDlm@ashevche-desk.local>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:
> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.

...

> +config ACD10
> +	tristate "Aosong ACD10 CO2 gas sensor"

Make this text to be the same with top comment in the driver and MODULE_DESCRIPTION().

> +	depends on SERIAL_DEV_BUS
> +	help
> +	  Say Y here to build Aosong ASAIR ACD10 CO2 (carbon dioxide)
> +	  sensor driver.
> +
> +	  To compile this ACD10 driver as a loadable kernel module,
> +	  choose M here: the module will be called acd10

...

> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/completion.h>
> +#include <linux/dev_printk.h>
> +#include <linux/errno.h>

> +#include <linux/iio/iio.h>
> +#include <linux/iio/sysfs.h>

> +#include <linux/iio/types.h>

No need, iio.h guarantees that.


> +#include <linux/jiffies.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/serdev.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>

...

> +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> +{
> +	struct acd10_state *drv_state = iio_priv(indio_dev);
> +	struct device *dev = &indio_dev->dev;
> +	int ret;
> +
> +	guard(mutex)(&drv_state->lock);
> +
> +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
> +	if (ret)
> +		return ret;

> +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> +	drv_state->inst_num[10] = '\0';
> +
> +	dev_dbg(dev, "Instrument number: %s\n", drv_state->inst_num);

As Jonathan already pointed out, use %.10s.

> +	return 0;
> +}

...

> +static size_t acd10_receive_buf(struct serdev_device *serdev,
> +				const u8 *data, size_t len)
> +{
> +	struct iio_dev *indio_dev = serdev_device_get_drvdata(serdev);
> +	struct acd10_state *drv_state = iio_priv(indio_dev);

You may make this shorter by calling it simply acd10.

> +	size_t consume = len;

Don't assign variables here that may be altered later on.

> +	int i = 0;

Why signed? Also it can be gotten rid of.

> +	while (drv_state->rx_expected_len && consume > 0 &&
> +	       drv_state->buf_idx < sizeof(drv_state->buf)) {
> +		drv_state->buf[drv_state->buf_idx++] = data[i++];
> +		consume -= 1;
> +		drv_state->rx_expected_len -= 1;
> +	}

	consume = min3(len, acd10->rx_expected_len, sizeof(acd10->buf) - acd10->buf_idx);
	for (unsigned int i = 0; i < consume; i++)
		acd10->buf[acd10->buf_idx++] = data[i];

	acd10->rx_expected_len -= consume;

> +	if (drv_state->rx_expected_len == 0) {
> +		drv_state->buf_idx = 0;
> +		complete(&drv_state->buf_ready);
> +	}
> +
> +	return len;
> +}

...

> +	init_completion(&drv_state->buf_ready);

+ blank line.

> +	ret = devm_mutex_init(dev, &drv_state->lock);
> +	if (ret)
> +		return ret;

-- 
With Best Regards,
Andy Shevchenko


