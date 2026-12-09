Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828844;
	b=UlNB/DqugEiEr8B5Chu6nDukjLeVv4RF6aa02GXeVKQ0fo40a13YnqgBk5hC5MDVkoYL
	 nKkLlA0F39qFUr9fWvZTeW1GaL5lJLwZI0BmYYDi2g3mX0xsihXZzGKzzO39r/rIk6dwL
	 QT9BSLiKXXv/BhXtuUAQWgCFu+Y5BvfzhKGJ1rhKq3BUk/kCpoc2huV8g65OEEHehAr2O
	 K0oNbv3zwlcTCR8iJ4nycDUzLzjgxKkd6fluvuMd8fN+MmJewo2Idhqq8PTtT02QNXK6w
	 c6RBZ3UCmQ0a0Ju5FXv2rtK5S5uJahJkKGwXbz7B8LqhCtHVw+pGJOjeOjkdRiMzWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VNX7bXLPKXfh3YENhszVDG3iWtZI7rkgrJAvv5tUw+A=;
	b=PW9g54Qjn3mdTdwG3R2QfEYyDY3z/XNuA24JKSsC9Anu9Z51ChJGsSARcajRVW/F+usx
	 oO8A5MOCgwXsnKPZcyTh5S8iEHZOrxMLxFkskXCKf8HjsQB2C9PZ6/5OWTLBq4NS3rzmD
	 uNJsW2W+LREVtdCoUj2JSxuw4hbs8z9DV2iuqPVlY64ILoWiusgRhAvcoAIts+4tyVpqg
	 Yo/ws3WXKZ/wTWwBS4B5BoaptmM6TjfX1KjYXrSYW4ssglL8wyPsIOHK3wicIjKwyyOB6
	 vUv6KCC0McB8YmPqVGv4Qyn9RIaUiXSJhZFYNDTE4UR99UWICY0kYNJ+iBIJXcXfkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDPNyahZ;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B079606A31D;
	Wed,  9 Dec 2026 15:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B079606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDPNyahZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796828844; x=1828364844;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VNX7bXLPKXfh3YENhszVDG3iWtZI7rkgrJAvv5tUw+A=;
  b=DDPNyahZSS/9Vmc4wmmhjJz4O/2n+peETynGl0wBEWjLl33CCDqoeKbI
   piUHc2mgJrpt4Mnrbb1Q31p/0eZRiqUUf9IXdlyfwMXVwitUYVLYki8C4
   JQXG3OGn482waZ8M+q4ZCRWVt92lIXhtwetvhJ6/mQ7c1btJobLhmnSo2
   Oq6sMG07F5P3GtpVCPNy5Wfc8ifexYqyjyQH9wg/ey2v307AwkhydVeJ2
   towynEN/knwBR7En8DSPlZn7Tujyeqp8AWhidTcjiPEoVm9ADJrc+VMJF
   IgK/DoAjfewiAUqYglDflY84G5xO0IPVpeIcSRtcOI6cxaRGth2lCmMzx
   g==;
X-CSE-ConnectionGUID: Ds8NSuD/RaaMKmNqaZSHjw==
X-CSE-MsgGUID: GQED6O1oQ4iINSiirFVftg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5802570"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5802570"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:07:23 -0800
X-CSE-ConnectionGUID: iRbq1yhXTbKktxZHTbZk5w==
X-CSE-MsgGUID: FAlBdLxFSNWk/7IodIv1mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15068189"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:07:21 -0800
Date: Wed, 9 Dec 2026 17:07:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: proximity: sx9324: use an int array for the
 sampling frequency table
Message-ID: <axlupsjQOIIpwrs1@ashevche-desk.local>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
 <20261209094636.7679-3-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261209094636.7679-3-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:15:36PM +0530, Arnav Kapoor wrote:
> sx9324_samp_freq_table[] is an array of struct { int val; int val2; }
> that read_avail() hands to the IIO core by casting it to int *. That
> relies on the struct having no padding, and the cast drops const.
> Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
> proximity: sx9360: use an int array for the sampling frequency range")
> did for sx9360.
> 
> No functional change.

Same issue.

> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>

-- 
With Best Regards,
Andy Shevchenko


