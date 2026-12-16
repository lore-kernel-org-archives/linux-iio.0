Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439889;
	b=as7sktYfXJPIRVJMuW7+/Z7bhNJ3Y3XL24YdmKONazI1HgExKA3zlFpGuSg3PZdIELI9
	 xfHUmf7Q/GMwbjCxAQvNdEvQUM0AJIoc70U+NdgA/lC4zq/+tg/PO6VJ6Z4bvPdNRzY3o
	 HW6Ygd8BF8x5+/5m6AnGhT3loyJA+dAWFgK+bMB83wtmc3LzFKyNlAcABxqbBxHcyD1IB
	 9U0wosf/elSnu5IThTjTKzB9qDFs9XE1VujieHdYios2BdF4Ly1RLulo5qY1+5y4nOxDU
	 9ckK8JR+lDcXzW19e2JF8NoBZz2uPB5g2e29ea4lbW0X8iwC6BfFbyMvnLftU9tDkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ltyS/TgYreCJlIoFbUF+syQC1iYIayVW1SflwyHdzK8=;
	b=DpvTpPUjMBXVZZ8eVvr0TteiUo801vpP0fSrBICodRa+yex5xgpT8N+7AXlsBZV4SV/9
	 Z5bD/1lHOLrO/fV3EYFxJDRjspjfQU+a8B/KQAIjipjqhphOlDnmoLDtWDQiHEY6rBHtG
	 bOtm5cv3XTJLY3PhScIEMEbiZJVQU/C1AjZhdbdBJ8ckjBSwhyxVIe/YhPrRm/HyK9nrC
	 69SJUkkuyfIQGgHLW/+Uko5OBxfta40V8lJsCRPSpjdotzXPLoqkuTw/fUYJZWgzCRFuv
	 AC6hHX3ajoTygW9CsaWIur1i2eTuTG0Y7krM87xS3qPdXlwoQbhTGMUYpnnCZbhz9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=faII4qIb;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6768E606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 16:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6768E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=faII4qIb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797439889; x=1828975889;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ltyS/TgYreCJlIoFbUF+syQC1iYIayVW1SflwyHdzK8=;
  b=faII4qIb6n7CA3f3PMgB0gWupg6nQv9AZJ3vTMRURdmHa2mPogDKiLIr
   xNpYW116PRbAYW/FSj+5IbwwZ68DWDMS0EpRcoSnc+LDSZChtHkgJIm6j
   8rAgGaWOImSZcyz2TtAX29srxKIepgqzPgq6juUmizG8Zw9u8sTxhyChk
   r0+mlE47kO3sA1ARZKWZkp/T+QAeO3x0L79eIpu3o54rHU5Twvr5At3jh
   d89hKpzLx+D6A04buBO0oRMjFNawbRNSegnMrRldZKNT3PbDbjjSP6S2I
   oek/LbzH9l0tKXUChOz0ZFn3s/4028EtUsalCX+WljAc47UT5SIgcMteP
   g==;
X-CSE-ConnectionGUID: UFlp/78sRsyt2hHtx6fdHA==
X-CSE-MsgGUID: pNK+uxqaSVKLGiwaWQTzLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6432474"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6432474"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:51:29 -0800
X-CSE-ConnectionGUID: 8e3cUbzSQXOdpBQblA2jNQ==
X-CSE-MsgGUID: V7ewFO8nQLuJO/xKibYurA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17565562"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:51:25 -0800
Date: Wed, 16 Dec 2026 18:51:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: radu.sabau@analog.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux-iio@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v3 5/6] iio: imu: adis16607: Add FIFO-based buffered
 capture
Message-ID: <ayLBiyAwY_paxtrg@ashevche-desk.local>
References: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
 <20261216-adis-fifo-v3-5-10f8af60e9f0@analog.com>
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
In-Reply-To: <20261216-adis-fifo-v3-5-10f8af60e9f0@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 01:08:04PM +0200, Radu Sabau via B4 Relay wrote:
> 
> Add buffered capture through the device hardware FIFO.
> 
> The device raises one interrupt per watermark, not per sample, so there
> is nothing to trigger on: fill a kfifo buffer from a threaded interrupt
> instead, using the adislib kfifo helper.
> 
> The interrupt is DEV_NOK, which is asserted for any DIAG_STAT flag, not
> just FIFO_THR_MET, so the handler checks that bit before popping the
> FIFO. The device cannot mask DEV_NOK, so the interrupt is masked on the
> host and only enabled while the buffer is.

...

> +static void adis16607_fifo_push_scan(struct iio_dev *indio_dev, s64 timestamp)
> +{
> +	struct adis16607 *st = iio_priv(indio_dev);
> +	const u8 *sample = st->fifo_buf + ADIS16607_FIFO_DATA_CMD_SIZE;
> +	unsigned int offset = 0;

Avoid assigning variables that may be changed or validated later in the code in
the definition block.

> +	int bit;

Why signed?

> +	memset(st->data, 0, sizeof(st->data));

Do you need this? Can't you simply zeroing the rest of the buffer after the
loop? Yes, it might give the whole buffer, but you don't need to copy memory
twice for the active channels.

> +	iio_for_each_active_channel(indio_dev, bit) {
> +		unsigned int size = bit == ADIS16607_SCAN_TEMP ? sizeof(s16) :
> +								  sizeof(s32);

This is unreadable style.

		unsigned int size;

		size = bit == ADIS16607_SCAN_TEMP ? sizeof(s16) : sizeof(s32);

> +		memcpy(&st->data[offset], &sample[adis16607_fifo_offsets[bit]],
> +		       size);

Single line.

> +		offset += size;
> +	}
> +
> +	iio_push_to_buffers_with_ts(indio_dev, st->data, sizeof(st->data),
> +				    timestamp);

Single line is okay.

> +}

...

> +static s64 adis16607_sample_period_ns(struct adis16607 *st)
> +{
> +	u64 period_ns;

> +	/* clk_freq_mHz is in millihertz, hence the MILLIHZ_PER_HZ factor */

Somehow this comment sounds useless. What's better is to explain what you are
doing here with a reference to a datasheet.

> +	period_ns = NSEC_PER_SEC;
> +	period_ns *= MILLIHZ_PER_HZ;
> +	period_ns *= st->dec + 1;
> +
> +	return DIV_ROUND_CLOSEST_ULL(period_ns, st->clk_freq_mHz);
> +}

...

> +static irqreturn_t adis16607_irq_thread(int irq, void *p)

s/p/indio_dev/ ...

> +{
> +	struct iio_dev *indio_dev = p;

...and you can get rid of this line.

...

> +static ssize_t hwfifo_watermark_show(struct device *dev,
> +				     struct device_attribute *attr,
> +				     char *buf)
> +{
> +	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
> +	struct adis16607 *st = iio_priv(indio_dev);
> +
> +	return sysfs_emit(buf, "%u\n", READ_ONCE(st->fifo_watermark));

Why READ_ONCE()? What will you gain? Whenever user space get the data it will
be outdated one anyway.

> +}

-- 
With Best Regards,
Andy Shevchenko


