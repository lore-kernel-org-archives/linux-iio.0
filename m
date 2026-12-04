Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377251;
	b=WR5DV4DoIXdYG4Vwmlbtr7QrdcoALabPToLAy0S7Vdj4ygoMlnnpDBYlGYiOnQIE1ytk
	 N2o3EU+TO9w5qLz4YyOORujv0JqQc2MFZlre0uwkE28EHvO/f8g22Sg9puslACLP6A6CB
	 in5qvZDcTY40sXR6T8hK4rQow5KvYFUpnxRytj7A69W1mGsbn0lghCwODsmcCIAh3D+GW
	 /zbOMI892KTdhPH9vLXXT23E30PbIMME7oTKXZQ7wrYrM2Jbqgo0xgC91hx43WesUV8gd
	 yOQgpHvx625pnbHKkONp1MYZE9TcK601rKSsiHa8TygjG4Q7hjylSK8zDeXL4RRAIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377251;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Id/aVoj5luts2jYOmByfLcxP+UU354PfhNzwaRigAWQ=;
	b=HfxuEbPkeHK0G8R5jzx2IL8/rZSSesWZD2loLIhRPIQWH4AF0/9tPod62wUL5ciC8eAN
	 CfTyPldjxaIoc9QnVld6XdEPnq0Z3cK5AqrU7K1WdSdfhp7J4Fg6HqrKuL+rbOKuLDMIl
	 TsH1ba5EkHGCJXUTJ3Qx+DrXoxVHg4lnEqPJ/XU9l/ryTce576tIAptTkEuK7k/x/5zCV
	 siiF1007XlsKItVkwy0/wC3cfCTqjFhH1wRvHxHMxR4P8OXUG7nwEEVuHnbW6tVjurKbo
	 WGQmo+v92cCvPBJlTTJogfrbNQUJ/vQ62FWw3jJfAfxKPc8KZ3ZpkhlGIwkf8TZRqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHQqK2zr;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54D8606A322;
	Fri,  4 Dec 2026 09:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHQqK2zr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377251; x=1827913251;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Id/aVoj5luts2jYOmByfLcxP+UU354PfhNzwaRigAWQ=;
  b=oHQqK2zrROKibZcLT8qNXeLOetSI0aXfZOS1tkSb5oTxBy+fm2HkkYbA
   CifZZqNG+XxXJJVwPbQf6o49Aj2wvZkfLBOMqkNSJRADm0T7lOTWKT42l
   ifVi0V3mL2DbZtSV05BdN3cEkwPB/g/0mprxWh4eWY3HLAN1hRRz7aWZK
   PPlV8dBwAa3cjEX79PrB9XPigpgZMhdynFSgsx4RrxnW0dHnPnQ5+8Os7
   RzA/d6RdqCoHsbLPXpqwmJChV4vXg0FZx/6qqwYuTzbyN6yLs2XWJZsfZ
   hObgQ9aLu4zUIGMvUSNqf+HdJStNKukbw3X5ktOVKdN7eASiIoB9kcXq8
   A==;
X-CSE-ConnectionGUID: ij7KsE+DSqCjrGfrAPj9cg==
X-CSE-MsgGUID: XFeQdg5gRjyvb/Qqf+uP2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5255197"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5255197"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:40:51 -0800
X-CSE-ConnectionGUID: 13S+56EySC2Dn7889+muMQ==
X-CSE-MsgGUID: xscg+6DhST2Ob9dSI4ZLdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13868942"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:40:47 -0800
Date: Fri, 4 Dec 2026 11:40:44 +0200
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
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 6/8] iio: adc: at91_adc: pass struct device to
 at91_ts_register()
Message-ID: <axKKnJa5F5ngvBSB@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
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
In-Reply-To: <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 07:30:10PM +0200, Abdelnasser Hussein wrote:
> at91_ts_register() only needs the parent struct device.  Pass it
> directly from at91_adc_probe() and drop the platform_device round-trip.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


