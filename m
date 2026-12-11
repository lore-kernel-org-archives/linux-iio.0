Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003236;
	b=ml4Nn18i4/xVNmgrnA2zBHQi7tynu3xoBfPLbuQFNWdsfS1Ywf7Hwrb8Nid6mVJe8tnw
	 DuvhdoFIzk6rVHvle9xdIqfm680qvCk+zSW/dytHcktn5ubWLJzLuQgO5NF5CM0BTuB2a
	 juHWtU3ZHONyVU1CqIZ6fVAPULpSI1cq1FPiXo4gFTyicivxJ09SFip/QayP8NvhAC51L
	 finXaDl93DjrE1gghCjjBY0YgAX1SeP0j7pQWythOYTJKG/RMcNevU1zyWI3vVuxWygAg
	 4M8uZJIlSyK4SVGkxpw2RV8joY48cbbyjUHmRmJHhH7ufbZ0kb4Li51vQAOILiYLAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Ebp/MJwBhJSkTNCwiXbXJ5WaWfqEMaq+J0/DofTu+TU=;
	b=U2gaa8IZPRstxTgJWhv74L/fZBr/qhq161BQ6jwVaurh4qW9oZ9KNifX16d4rH//L3LE
	 Su/91gok2RgvdERh8/VObfU/ysgcpNrKcxfzepE7vSejQFOwpfTKdi3Zb+7B7qB1VJYfW
	 SXkaF19lp+rXQVqPgcv+MhauTwG3X6JKSB7CN3cOCc/SjLgwu6hG6f7lkCzDTGtav58ce
	 tznXdJuqjpQo8gKBAh8ZGi1DUGiH1x2CV+OWUbQj/6G814IPQDrlKgmXPL+yN3VpmwsiT
	 3m5wAoOZahDe7fMQXOcdabFxuqOaoiwr4ix0DD+O3OSVhiu1u8l6Zujn073ye2IRJsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rj6Z9g8O;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FE4606A31A;
	Fri, 11 Dec 2026 15:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rj6Z9g8O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003236; x=1828539236;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ebp/MJwBhJSkTNCwiXbXJ5WaWfqEMaq+J0/DofTu+TU=;
  b=Rj6Z9g8OFaSSaxfsGvbriFrzxmW5BLqCuqFgb4p2QttsltzDVT0Yg2g5
   S+/EKmiGlzOTfNiTLVMN+oOb0pndgNOC8wjML+6kRjcYz050TJUgfq7/k
   ChHYjdEOPhEMIs5bEwWQrw8gYzFx1GRP09gqAizKJJXEJjlb+93yjbo0g
   WT2m48SrpA6thmH9DeRQAOpMm3WJD1MzxB8Lmh590qUWRU0Or+BeY/3Pw
   yOny1uhdRFdBTflmTHXE+buiGP+FB86qmAOOQVWoRzlhwPB8QAclGnkrQ
   5Q5TLpvUfNbhKJ6dETQgSqCI8HLuguIlrQLZErsxNfqyvfHOqYxwB87D7
   A==;
X-CSE-ConnectionGUID: qYIldWvsRUuj2cJHEvEAIQ==
X-CSE-MsgGUID: zP2UdblkQxK5FqV11DMB+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5933637"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5933637"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:33:55 -0800
X-CSE-ConnectionGUID: kIGEktDmToSZtPcz1ZXDzg==
X-CSE-MsgGUID: CNXdWXhcTd+khyAr+OzRSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15660635"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:33:52 -0800
Date: Fri, 11 Dec 2026 17:33:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, Michael.Hennerich@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, songqiang1304521@gmail.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH 2/2] iio: adc: ad5940: add driver for AD5940/AD5941
Message-ID: <axwX3qjWeEI97M9F@ashevche-desk.local>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
 <20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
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
In-Reply-To: <20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 10:28:12PM +0800, John Erasmus Mari Geronimo wrote:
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

> Link: https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf
> Signed-off-by: Song Qiang <songqiang1304521@gmail.com>

> [Jem: ported from the 4.14 GSoC branch to current mainline. Fixed the
>  module device table, the IRQ handler, the uninitialized mutex, unchecked
>  and duplicate channel indexes and the offset binary scale. Replaced the
>  custom channel name attribute with the standard IIO channel label.
>  Added a regmap bus, reset GPIO, supplies, AD5941 support and debugfs
>  register access, powered the ADC down on unbind, removed unused
>  definitions and followed the datasheet initialization sequence]

No. Avoid Dostoevsky novells in the lines that usually needs to be short
enough. If you want to describe a long list of the changes you made, add it to
the cover letter. Moreover, you missed Co-developed-by, however I believe you
haven't even read the code...

Can you try again with less AI leverage and slop?

...

> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitmap.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/completion.h>
> +#include <linux/delay.h>
> +#include <linux/device-id/of.h>
> +#include <linux/device-id/spi.h>

I believe Joshua already told you about this.

Even if not, take this stuff back to the internal review in ADI and polish
there until senior engineer with experience in upstream gives you a green
light.

> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/interrupt.h>
> +#include <linux/irq.h>
> +#include <linux/jiffies.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/spi/spi.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>

...

> +	st = iio_priv(indio_dev);
> +	st->info = spi_get_device_match_data(spi);
> +	if (!st->info)
> +		return -ENODEV;

You need to participate in reviewing before submitting your patches. This way
you can learn about this particular place and what we want to see here.

...

Jonathan, others, should we in these rather tough times, *require* that there is
no patches will be accepted (except maybe simplest ones) from anybody who has no
review track in the subsystem?

TBH I'm fed up with AI from every hole by people who now thinks they enabled in
a God mode.

...

> +	ret = devm_request_threaded_irq(dev, spi->irq, NULL,
> +					ad5940_irq_handler,
> +					trig_type | IRQF_ONESHOT,
> +					dev_name(dev), st);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "Failed to request IRQ\n");

Yet another silly mistake because you don't participate in the community!
No, do your best and start *reviewing* things first.

-- 
With Best Regards,
Andy Shevchenko


