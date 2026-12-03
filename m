Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299045;
	b=gX8B8TlBynK12ndk49SeALCSUMaMo4X5KbkCIkDXJpo05zsh/f6iitmrsbJVlzkL0qHw
	 ijoYO7AIM4kkXFrYDvnEyjh17cZCl72Un8XQcCjbgyvUfsFOg1g6h+cR2Bymd2XpQ+IGN
	 3sRJ3M0W2ZlJRzG2e5vTIlnMXp8TBxsMsZZXqej5Imq/l6+RFzzPVVnMw2zSBtNvZbT9k
	 SjCEJi7WK0aMhB9iVyOfhMnnuAx1i6b43zwEl6D8y0Ro1GHjqzVeRHQb4MZW4+NhPmUvB
	 bhUrci9PAvVZNfxN19oKrW+broOP7vhlLEqI4P2LETdGSiVZgVkWn0uYd9WaDUmtXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=GLLPnUmYSiuCCiTnqRe5Eg6fCvvzJUPn5tBjOw/woQA=;
	b=lQgc8oNRdaH0PbyOT79+GQkinoSKpzSWuiWoNcuS1Kq/jRtETgJ/SGqTouXAjPv+zI/k
	 n/Vz6iFIk9ecqGRUGfoiPR9s2CgbMkIZBZdyyxOw14N5eAWg8yljN6/oiAYtebVnragl2
	 8rbJ+NdEoXe0j+T9DKGl1L56nIlsN3n2abnYwDzseYhZcZhCDgYGVFvmnAnZ4tEHTpW6a
	 PjBxgGJscUYb1ko1y+qR0hnXkscTBitUVJITvpmGac+W5d0ouyAwJpcl/uXJe5ajb07mf
	 zXJOOSjrKiNVaqc47FIESTL5FKn9ObKBC5+pmXNqoul6ZhUyXSgLqCsJz97F+oBDKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z1OpMLAM;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AD8606A32F;
	Thu,  3 Dec 2026 11:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z1OpMLAM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299044; x=1827835044;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=GLLPnUmYSiuCCiTnqRe5Eg6fCvvzJUPn5tBjOw/woQA=;
  b=Z1OpMLAMfHIxP6CTyP9abLrLFoB9emUGEL155hdv4CI0xaXEdyCZpoZD
   YUGUSGG34a2AGuOYfVDjKYD4AAK7/EMMKMIVGdHlaeaG963qs/ZHV1KaE
   bhMrGFFqQmyk5jF7I+rxzH92IYQCcW7+Xyvtxr+684oGd9xgBOWgVY9m8
   MLB1ZWxy5SQhpeJxkCUkFYNlnLirR8Ll+XPDSSOfQVwlRB/1jYdXOSiCK
   7mdXrS9JYvYgb9mF1QNNdrDWgjy72KtdrySX5NFZvpYU/HfKELJUM4yr5
   lp9FXLWdwKc11iaGbxvltPO7aOQkEd7iXnHfjaqunUpl32GlEsh9CwY7e
   g==;
X-CSE-ConnectionGUID: ujclcGVVTheKkvTj9GHpCg==
X-CSE-MsgGUID: GriI8vaUT2mIkqC7R8YYsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5117282"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5117282"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:57:23 -0800
X-CSE-ConnectionGUID: bjDTTKPZQdmiRyh/1IIwow==
X-CSE-MsgGUID: H99YGqC0Q/+Q1t812FI64A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5274245"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:57:21 -0800
Date: Thu, 3 Dec 2026 13:57:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 03/11] iio: adc: ad7266: drop platform data support
Message-ID: <axFZHrhFnrAdBB4D@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-3-0fd64abe73f4@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-3-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:35PM +0000, Nuno Sá wrote:
> There are no in-tree users of struct ad7266_platform_data. Without it,
> the driver already falls back to a fixed address, differential mode
> and the 0V - VREF input range.
> 
> Drop the platform data header and move the range and mode enums into
> the driver. The code for the address GPIOs, the pseudo differential and
> single-ended modes and the 0V - 2VREF range is kept so it can be
> enabled again should someone need it and add firmware properties for
> it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

...

> +	 * The address GPIOs, the other sample modes and the 0V - 2VREF range

Oxford comma?

> +	 * are not configurable yet. Keep the support around in case someone
> +	 * needs it and adds firmware properties for it.

-- 
With Best Regards,
Andy Shevchenko


