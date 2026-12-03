Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318245;
	b=IQ8Sc+Ln+SXXQJIoyXMy/dG/3GfcJWrsGQ435bDaONpujtr5URzELyaTCqFRw3BOlkk2
	 e2+aq2v6dLly48ME5mplGWSzVqPc+ImDVQEvrBzE5WH64hcrr4inzNp+zkhN3EMEpWpD8
	 YOTzLTvrfNTSA1KKiojivKEkXpAZx7aK4PvfMCIBtvZZCpZdVowx7W9xjHaFxeklhZGoE
	 jT1G2ds3KhIGhqKYSRkIK99yuoiPxtNG9xQ0qRUHaRjl7VqIF2+CrdLSb/XeNofjK2QdQ
	 hRJLXXTW5aEqQELBQ556Ox+lCW+TFu4CJ806W4IUDoCMLOR6DuDjOm9xuqBmHWvY/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318245;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Hy7GkXqzGv+3mv/c87i+PrsT3vg41Ofb8TkPlBQrG8Y=;
	b=jXuY80lmNWEzybrN7Iz1w3tTidrB0bT+aFIEI3klAVO5/NzNnoeI/tacnd1yotUcyUH9
	 d0xcvNU1qpT3EYzYo32XBPeXzdWloBm+kS46ePkBH6dJyzkBkiuBv6kNV5vBlXjNsfcz6
	 eseS2CwVQayQy98RvH9gqqqRzo9z+qX4cSzzW0/S6MvErRPednd51LLrnr/y4ziYVFwvv
	 r1xTBrvUVTU43V1IT6IEUnyVssFYOcVSfk6Bgpke7jjPJQayTJWjMDSpocsu98J6satjz
	 o1mW2Ytz5WgZktxVETc0zVjHAbxOTKwvSPW8MlGelsF1Wrsn0960A1/m7HNdrcJ97qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OfO1vMK6;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E20F606A337;
	Thu,  3 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E20F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OfO1vMK6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318245; x=1827854245;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Hy7GkXqzGv+3mv/c87i+PrsT3vg41Ofb8TkPlBQrG8Y=;
  b=OfO1vMK6VGj8wpXs6TV/WIXNy9H4pE3bO6t3eHjfMok4642fBTX1fTQa
   2iqmxNmQRkp+bR3okTYXUSMspwvA30fDxzd1Sg/icZPAbvt65m2C7z0Ea
   NM642R8tzvY3zzzn+qythHa5avfL4Q8UfPXKDSIMNrvyWcMN3HL1or9N+
   yOWjjendzwUaXtC88zOwCXfrMCOPkmZsc1lkaTSxbxlq3U74LJeVHTX6Q
   N61vcNWQoxPacqkvt1QCLrK4890LrE4Knsw/x1fxMjs0cvRibSOXrqkMR
   GNd6jtZ3gYrDDLJnv1lXFXlJAyPSZIjV+VSl/yC0YXqr2aR+SZSllgEv6
   A==;
X-CSE-ConnectionGUID: qWCnsFdeRj6VmHFw91oeEg==
X-CSE-MsgGUID: Gi5udjBuSuOTowuo2NNAGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261369"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5261369"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:17:24 -0800
X-CSE-ConnectionGUID: 9ZoLFDmVT2iBeTV5sES8IQ==
X-CSE-MsgGUID: yL4D0sfMTlKc0Y0MfPB/Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13723080"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:17:20 -0800
Date: Thu, 3 Dec 2026 19:17:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 11/18] iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS
 range on AD4190-4 and AD4195-4
Message-ID: <axGkHungTB9HgcFx@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-11-18578ab50524@analog.com>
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
In-Reply-To: <20261203-ad419x-release-v1-11-18578ab50524@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:19:51PM +0100, Janani Sunil wrote:
> The sinc5 filter of the AD4170-4 accepts FILTER_FS values 1, 2, 4, and
> multiples of 4 up to 256, but on the AD4190-4 and AD4195-4 the lowest
> allowed value is 4. The driver has a single table of sinc5 FILTER_FS
> values, taken from the AD4170-4, so on the AD4190-4 and AD4195-4 it
> builds the two highest sinc5 sample rates out of FILTER_FS 1 and 2,
> which those parts reject. Both rates are listed in
> sampling_frequency_available and either can be written to
> sampling_frequency.
> 
> The same table supplies the lower bound filter_fs is clamped to when the
> sinc5 filter is selected, so the clamp does not lift a FILTER_FS of 1 or
> 2 to a value the part accepts.
> 
> Give the AD4190-4 and AD4195-4 their own sinc5 FILTER_FS table and reach
> it through chip_info, and take the clamp lower bound from that table so
> it follows the device too.

Can you revisit the patch series order? This seems to be better done before you
fix div_u64() case, no?

-- 
With Best Regards,
Andy Shevchenko


