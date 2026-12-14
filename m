Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246307;
	b=oJc0luaHiWHhk4/CWY9fpNL0I2+1dX2TpUEgqU2zVaD92+eh6vMb/NNeHev73s4CrQF7
	 lZh41xnNdEWoPMdZcpZcMaJWlZA4uG5OvwtERJa8TGVcu+TijdcB75OICsEvx5zTzgiuW
	 o0mlBZukdz52R4fKPVX3hr9creh/LZydVBTl2p13qRx5Ox7ftntToGWRsXak8aW9SlwY5
	 y6vjmhp46caZ0AJSjnOyKDy13+SS/HcnJ/W8OPfC6Bis7/ja9/YTe/MVw8jT9rmDRTrqM
	 Wz279lEJKzK2k7eik5KgmWa/wkVq270k1bSw6zsb6bUzvmbOUoHgsWdD4xVyKKM0Llg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246307;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LTKwmhJEHXGrNWsuuw1j+HEraPjEEsSmlGq2WJ6TrDY=;
	b=rp94n2BQtIAV78ePTsy1Ycsj5FiPXlBCYKMeHG2xLbEbWBTRtjGebnw0a32q7nb+BHet
	 1iEOK6L4YD8qrYYzansMQDwnzJ8gW4ZpA7xNti66bcoaqrDvXHL8rygq9dBEW9auPiqmZ
	 gLAaRa9ECgOYc/3nsQ5NFb7HozGRdD7a5bq9Sr/PoJwy5OrI2VH8g5dNl1HvEmOGmDVrC
	 oyn1zy/TYbCvBC13aoLslAlo8LP3MnvXg6f77zE7NP8lHngdXAZVVTQXpEhxZxupnmXCt
	 yGKBjFhUT7nC/MvBu5Rh6+jiVRP9j17ST5OHtE/rY6ltTL4vY6zZE3Va47JcvYCZqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fDHqOBEi;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0334C606A31D;
	Mon, 14 Dec 2026 11:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0334C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fDHqOBEi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246307; x=1828782307;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LTKwmhJEHXGrNWsuuw1j+HEraPjEEsSmlGq2WJ6TrDY=;
  b=fDHqOBEiJcfmTvCCSvNHT1eliItJO0swCEQhJhBBLEiUsfKwTMBgLhlp
   oZioQwIiTdQHsMhFWu/JAbRzziFM3EWjIS6AT4nqE9y6p6qutxNMoe1MX
   yJvymGKuhDFjs6vi5cUTp6FaZPh9Ed//mfSlRHEB6Fz5cfVc98L95Q/2V
   HWFthIG9IUNCXF5z1OCztGj5JBvHjcJzHkTj+UVhXemTVTW18zSAqbNK9
   UdzFSj9WEUHPQ9CsdmqT9k7zbKo6iCYWBrfWSOmU9IZR12Lrt4q2bt2xE
   l4VArLf60Sq2akmY7rzTpQXU4mvZitSnlvlYyNcuCFYgTFghyDw5ZVrG3
   w==;
X-CSE-ConnectionGUID: O2+VWeO4QtCoyRSLqvWBWA==
X-CSE-MsgGUID: jLglYwCtQFCkpSHAqEQl2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6191100"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6191100"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:05:07 -0800
X-CSE-ConnectionGUID: XrRWP1gOQsWK7yHeg+i1ig==
X-CSE-MsgGUID: 6uJLUfqIQru5M0pLNczRZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16417162"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:05:04 -0800
Date: Mon, 14 Dec 2026 13:05:01 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: jimmie.lin@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
Message-ID: <ax_NXTnmzUnV3o9g@ashevche-desk.local>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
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
In-Reply-To: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrote:
> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
> accelerometer. The driver currently supports acceleration, temperature,
> a mount matrix, and selectable range and output data rate via direct
> reads.

Why a brand new driver?

-- 
With Best Regards,
Andy Shevchenko


