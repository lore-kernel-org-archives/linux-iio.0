Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523515;
	b=qq7+rsPTa0KvOW7/pClsoTLwrefLyQf+E8wLSjb8rF/V9UDniD4yyRw1F/u8dtz9Vyqn
	 /TVS4wtbd060cPjGCic4RxTAomZkqj6ovpWF4oe7narZlYBeMzTtVBOtWvrtVmDnkE1yT
	 KUlXDblzaEFitP9/GBWSBYC0o0SEgnBFA37WGfs9eogJS/c54r4dP1GuUVNOwGw9QvHnk
	 fa2OGeFmh77BEZBdMopyd002nzNboDmd5XZiUvG3EZySjMLcnDZ1HrY4zcRF6+VckzvqZ
	 57TSoAJRG0j4bDD0t99UHqYoQsMI2Z/NtHet8K7akkrZgnmM91Z+geDO3bn5BLHpw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523515;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=qCrpZOSQ4kPirI6/pJrn1/P77CyQd8Ezr3H031SxgJo=;
	b=pF3EgCX28ym767U4yp6uv7l/u7lWxuN6BFXQR9o4Nm4xozkhCxftpaewMZ13AIn1Conf
	 6ZSbrvooSTC1VK/hSNGMq2rfjSx5UasqE7V4mgWzbT17g9fQ0cj/hlOSkZlYxMR5pfUuW
	 qxzAOk4BGG6dNPlQCdPIcba0voYnHl/fuDoDW9n3YUJXJS1mTNgXvfApALRG1lI8kJO0W
	 0FoZXBQ7JhhszIlMkQEDKElm340P90mXMzMymDSD/OgKJDJZwRFVy9PIjsVYvdYTegttH
	 qGtlBFMRkOKScqWIc8DWqoiF2qJckvhtLaw87kqxG5LHIumX2gRb13fPt71T8/bQnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hFUm58D8;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23202606B7E9;
	Thu, 17 Dec 2026 16:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23202606B7E9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hFUm58D8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797523514; x=1829059514;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qCrpZOSQ4kPirI6/pJrn1/P77CyQd8Ezr3H031SxgJo=;
  b=hFUm58D8Tsbk3qmOybe/bAZ3H3m+Z8lVcuVI5deh73Tf2+U38d+qC1H3
   K5RHWOiEWo1tha0kl5JlfaWhx5rXnitqv0OUYTqEJgYH2vhqR3slE1N1G
   9ZA5AYZAFz3XtqEquiBOi/6hccrtGF/9riFvFgw8zZsJxaGofjKVbjAeU
   r3xv+oLnEEnI+QYN6g1ADEp0tjz85DGZafBZDnfHTWTH9LLCZFejZhdkU
   5rub5LAcMRFYqeY8EJQZLKwYWxbBDxS+PhnvkQ+hf8eVvCP1PGWOYyWjH
   zuMITTpngeOBq2sOmhIM0fHaWGIsncx1Z6HSokwjkcwMCMftICLw7opgl
   g==;
X-CSE-ConnectionGUID: llSYHE0fTWKqjYMRyYtTQg==
X-CSE-MsgGUID: rQ/wD9rHSI+5LHZ+3zZfGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6561059"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6561059"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:05:13 -0800
X-CSE-ConnectionGUID: z9CFlpFdT6u5R6h1pTIfig==
X-CSE-MsgGUID: AcqX3wBFR7SwqbKTdbiKIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17968674"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:05:10 -0800
Date: Thu, 17 Dec 2026 18:05:07 +0200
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
Message-ID: <ayQIM-vAKuE6MoCT@ashevche-desk.local>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
 <axwoSf5fnPYJHDlm@ashevche-desk.local>
 <20261217034738.GB2022537@u5ce4748bae3b54.ant.amazon.com>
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
In-Reply-To: <20261217034738.GB2022537@u5ce4748bae3b54.ant.amazon.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 03:47:38AM +0000, Akhilesh Patil wrote:
> On Fri, Dec 11, 2026 at 06:43:53PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:

...

> > > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > 
> > You may make this shorter by calling it simply acd10.
> 
> OK. Changed drv_state --> acd10 variable naming in this function.

Why only here? Be consistent across the whole code base.

-- 
With Best Regards,
Andy Shevchenko


