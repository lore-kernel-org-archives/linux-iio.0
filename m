Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319229;
	b=CVHeoUv6sxoCVdyZq8WrlfCpLYDra9Ycmu7iixtKEz/2aeXUqVbp5ZbtDsKATcT8jSPK
	 KC/evoUAocDyJ3hqFYF9Kropd2f4jIbzOmWgwy9H0LOOsETwB+oOj3x6wWV6jZ5GIMU0V
	 uZrXMoUVTofxQu4pLbFXh3f6BTdoCEcMaI5DTrX5iHFbzryWpafbYHW5BUpPW2RqU+2AA
	 S5ANAmhaS3JdOYoLxHQZOlrN7CZXxf9eoBFXco8zsz2VjlprjQ4rBw+wCjJZy0f6qDxNf
	 ux++jynTUfGxax/IHG77Lkw3r0fH7HswoFm1dlDqUjaGOlBPvFvUlIrlL63cCRF5uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319229;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=yr0+dAfBrAXY9xHeu/d5N/Ay+1nJUk3Hdi3ssROvC9c=;
	b=337EZQcbIcEEJQq6IRElBt4EPrEwAcbjFi3/Ynb78SrHt407NKV+Q9n9QhPcuWkafzS1
	 XkJEVQymaXt2/j8wIDPbWai1G89RG8iv0L6Z7LlhIeMAy27fje0wFYr6B2i3fzjaSJjsI
	 oE283j9md2467aqo3XH/LJP7CS9nJAbbf0yKs4VzFUOhBWHnD6AOS+vWSG7QAAoKPdOWp
	 rByBUAM67E/qycGEE4HhnubMcMtIF9KuqC/5qBjTHdFQHhoy5FDJBFWX987r7v+KAaHvs
	 sB0UGV0itqkS3nev8KRyHIG7tj/0MFoD8avhLoHMED5QyWRw7xrNNjtZpsZnMRkUIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=be0tPDI0;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7B260A2617;
	Thu,  3 Dec 2026 17:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7B260A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=be0tPDI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319228; x=1827855228;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=yr0+dAfBrAXY9xHeu/d5N/Ay+1nJUk3Hdi3ssROvC9c=;
  b=be0tPDI0wRlckrZLbkxxOBZWIKjiife6gNnn96vw3qIwih1JHF54bIDn
   ijnBxkMtN3H/wYli6BtnXD2q/Us9uQMiSDNMyfGd9AxCOlQ6v+K68ZyKs
   Z/sYX2NtJ2jvOyHpXx6ammqTwXePHrEGxc3gq9+YEsWxpZmzhbCKOne5O
   z+z0mPHp+nwwY7Rq/z5nOpDNtHSsZj7vbxL1+3hXzgtE+bjvnBdDi/bK1
   dfET1Lwohq/K598Sp6FGL8uC7xgYrHkJ5pQ+hs/XHSOv5kdmWGR05atrG
   70B1mEB9FXo9JUlZqFU7sRj5NS2ipKylJJLAQeXUQnBuZE6BnrrvFazQv
   g==;
X-CSE-ConnectionGUID: pJt06AvvQ7urHv0tPAXH2w==
X-CSE-MsgGUID: 6PYCtyAoROetW1QXdYixJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5335830"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5335830"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:33:48 -0800
X-CSE-ConnectionGUID: nefg2j7mRi2Siv5aTOczwA==
X-CSE-MsgGUID: bbZfLdtGSW+rjmGdVqOaDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14144719"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:33:45 -0800
Date: Thu, 3 Dec 2026 19:33:42 +0200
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
Subject: Re: [PATCH v2 10/11] iio: adc: ad7793: drop burnout current support
Message-ID: <axGn9jBhSObLqB5P@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-10-0fd64abe73f4@analog.com>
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
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-10-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:42PM +0000, Nuno Sá wrote:
> The burnout current sources are meant for diagnostics, to check that an
> external transducer is still operational before taking measurements.
> The datasheet asks for them to be turned off during normal operation,
> so having them always enabled through the configuration is not a
> sensible option.
> 
> Drop it ahead of the firmware support. The burnout currents can be
> exposed through a proper interface later if there's interest.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


