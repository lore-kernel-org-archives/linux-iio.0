Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320412;
	b=v7jI0taFl3DEPl/W6tVhabQkYyzGpkIbeSyi55lgd6rUgYkiJM78Ek+KfbWg7pFTGSns
	 FSLKhJdGTeSPEzCem5NlXcjqhfilJOZPxU69BvqmKs5/Roz89KuHGqA3pazWP0cvK327Z
	 X8aQrm12C2khcSMUZBzR0hhrg6WC/t/AD06ncb3ardzNIciS7UhFdwMGH37EezL7+lE0d
	 /1pU+Hbm3wu1JhqfSm+gumiaMFP1VNxR+1un0t2yuhMNOL1st7c3rphIIt4/ty63UpWM9
	 awvo8Ahk/IQBW/Qxjgc1bhp/rzkUm8LnXt0ohk9fjoVYtr0xy5UTkqwDBbInYK4kSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320412;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6bVYyrU1jqbwJ5y61VF2KjF6Aw00qnpO/L7X0TbBsOQ=;
	b=a4G8hSSZbAAwkk2AR5bXMQIH6lJzKFFk+YTiHgZL74hDYbHruNTRU+JmhPwRmizsSKSa
	 HbMu+4uNBGuhrpU3Go3TZ2O5OvF34dTSuAb4LcfU9z8odO6OCpTqq6r/Hr3oqgFftRhKz
	 d9B4S83mwEwA5J2xlYhrOp5AOC0MZbGTB02jhs4o+fvCvWvpoNMJq3/CmnOf9cw01WU5k
	 AOoMy3Frjj7oqcvVc6TN7jATj7em+kI0JndEqHIgljH0fuQVzgsJIWoQsyV61T9B/IJF5
	 ZoCabNBVDVJnwf4yWcxVUkM8g4U3tHU8lRxKOOWUGGcGiY+ChZYWVcUzLHwzkaZmgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkkLXKIK;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A1C606A322;
	Thu,  3 Dec 2026 17:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A1C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkkLXKIK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320411; x=1827856411;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6bVYyrU1jqbwJ5y61VF2KjF6Aw00qnpO/L7X0TbBsOQ=;
  b=CkkLXKIKAtm0ydJoNV4BMLHlINeuDiyJEjiXqcIjk4DV5xwFquf0Ra9e
   5nTAlx+a+Mnkn7IsLZE5EbvfAzFGYmSAYGTG/5AdsBUIXTfuNjHuuTNyr
   6X8v02LoxA+/J+1+cyaMRpo/ce1udc5HkDYtJKDWaxyMDB6j38PLJUHAF
   dbx9ovLW8h7see5o6SFo7dThKl7uH17dhbsKosroOITJ4m/y4+y/iuGMs
   AY79zI9O49C6mwF9w4EwqiOOdkTnR9cK+L8Y/jBzSJM68Xx8KC/eHhigG
   snq17QStAkEPjsinQTUuH/zI90aVi+88zTeFjSOAN6fXJ1ltLGuWo7cEB
   Q==;
X-CSE-ConnectionGUID: xyisg++jRUm4naTJAnsfFw==
X-CSE-MsgGUID: BwEAVJUcQWKb1vfNCF5Tzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5307289"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5307289"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:53:30 -0800
X-CSE-ConnectionGUID: H0BYV59tR5+ezQM69Wutdw==
X-CSE-MsgGUID: 7xg6oL1IRcS1nd4WT6+Dqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13903426"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:53:26 -0800
Date: Thu, 3 Dec 2026 19:53:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Maxime Ripard <mripard@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 1/8] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
Message-ID: <axGsk_NzsAqWB9ZJ@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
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
In-Reply-To: <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 07:30:05PM +0200, Abdelnasser Hussein wrote:
> at91_adc_trigger_init() and at91_adc_trigger_remove() iterate over all
> st->trig entries.  External trigger slots remain NULL when
> "atmel,adc-use-external-triggers" is absent, so skip them in both
> teardown loops.
> 
> Keep this as a minimal stable-backportable fix; the devm conversion later
> in the series removes this teardown code.

...

>  error_trigger:
>  	for (i--; i >= 0; i--) {
> +		/*
> +		 * iio_trigger_unregister() is intentionally not NULL-aware so
> +		 * unregistering an unallocated trigger fails loudly.
> +		 */

No, this comment should be in the kernel-doc for iio_trigger_unregister().

> +		if (!st->trig[i])
> +			continue;

Then it will automatically explains this check.

>  		iio_trigger_unregister(st->trig[i]);
>  		iio_trigger_free(st->trig[i]);
>  	}

...

>  	for (i = 0; i < st->caps->trigger_number; i++) {
> +		/*
> +		 * iio_trigger_unregister() is intentionally not NULL-aware so
> +		 * unregistering an unallocated trigger fails loudly.
> +		 */
> +		if (!st->trig[i])
> +			continue;
> +
>  		iio_trigger_unregister(st->trig[i]);
>  		iio_trigger_free(st->trig[i]);
>  	}

Same here.

-- 
With Best Regards,
Andy Shevchenko


