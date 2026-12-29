Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546103;
	b=X7cwhe1N4UT930P9i8ndJOoCKPpxYr8aHeq1DdSsvqg/TOFhcwN7oKxbQ7jLMm7bgJjG
	 CcM6cRlxnw27FjA9SOZSY2649ykJffhcLEO54z0HCCYFn2G5kWtOMblDD5dmwaWsHKqa/
	 K+U4o+/nrZJUgQYsJjwhQ7odCMidEY1d2JWFpEZBY5LguEU47LWjB2iCikUqMf55Wz99z
	 iNmQLCvFDDAuoRznqDbm9mpldDBX2lxQQd4g+zTt6+IbA/xhI6NK7NRCcmX7iaGe5vq+4
	 llEp4wzX1BeJj6C130+bw9I2m15FQDEzgvMtKFwQZI/YKQLrOYuTGZgWvvwmXyl/ZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546103;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=V3W4ocajwAeNI6pkmtyhBf1JI6xXLBmO5j2fBqgzkTQ=;
	b=PyJ7/1Y+xVwMfHg0g1cD2Qt6iJ3n3CF4xWmcXov33YyeWTVEtfkM55Xm7NaGKBqrYui6
	 47hkYLmN9+3r126HWfRl8wGGLsvJq1aJ+LrfYd2bp+goMpdbBaJIs1iZwVm/u5lARMiWt
	 WdXnNbpHluSCF3y2SbOmapI9tun0VRUVxC++q9Tl3Bie5yaI6/qBxIKGYCxCIUvONIBuI
	 r/ucmX6nza15wdKlNJ/NzoIYTCAwUKO7i0LKxH1uYamkD5gBeGnkVtyKpUKl9+y4pymDc
	 gYGIV9aApO51YB/PW+grY4f6WaYDBvo7j4eRysDurLhiz40kROGmUO2mV5Ch8SdAOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g8N8EA6o;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE7E606A31F;
	Tue, 29 Dec 2026 12:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g8N8EA6o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546102; x=1830082102;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=V3W4ocajwAeNI6pkmtyhBf1JI6xXLBmO5j2fBqgzkTQ=;
  b=g8N8EA6oRUSflxAZVVPmhB+r7zAdXdiEeAuRp20XPtt6sKljc08hpObJ
   iZ7SctpYmnMcQVULozhXeE2J2XpOCx5eYHErH+q0i7jK1InmNwiNlEge9
   QnzTLDDYsBld9rZquruZMSYlAk5eARKJ1zTwa8YztA+dfU+NfdXD7YNUV
   qLgzZZDMlAkr0JLdu0mqxSc1wayUPoiAe3Z/mhcLRVgs0vUXf13ffk3/L
   iyQDdgrdW60FYVxr92H6OB1wMoLFBv2EAMqNdCA2tClZugV54CclCBpT7
   +nzMgmGZ10MjcHfLmFXZFYxxV3yGhv5wkx1Igqq9BzZzI3hct909AHxcC
   g==;
X-CSE-ConnectionGUID: DCbz69uPTf619SicQtVTLQ==
X-CSE-MsgGUID: 27WU2FrUREuQ1wGjXxE5XQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7348284"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7348284"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:08:19 -0800
X-CSE-ConnectionGUID: 8KPtYkPASTqX7eFAZP2QnA==
X-CSE-MsgGUID: n+ETx63hTYWPi5yceqxUfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20750459"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:08:16 -0800
Date: Tue, 29 Dec 2026 14:08:14 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jonathan Santos <jonathan.santos@analog.com>, linux-iio@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	marcelo.schmitt@analog.com, nuno.sa@analog.com,
	Michael.Hennerich@analog.com, dlechner@baylibre.com,
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH v2 2/3] iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ
 for sample rates
Message-ID: <azOiri-b0hsJ4nxJ@ashevche-desk.local>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
 <ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
 <20261223172956.2760c3b5@jic23-hlaptop>
 <azOL6qsGKfMWswIc@ashevche-desk.local>
 <20261229114631.42dcc829@jic23-hlaptop>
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
In-Reply-To: <20261229114631.42dcc829@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 11:46:42AM +0000, Jonathan Cameron wrote:
> On Tue, 29 Dec 2026 12:31:06 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Wed, Dec 23, 2026 at 05:29:56PM +0000, Jonathan Cameron wrote:
> > > On Tue, 22 Dec 2026 22:34:03 -0300
> > > Jonathan Santos <jonathan.santos@analog.com> wrote:  

...

> > > > -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> > > > +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,  
> > > 
> > > I clearly missed these when reviewing before, but to me this looks very
> > > odd.  I'm keen on these constants for avoiding counting lots of zeros, but not
> > > so much as a way to express the 1, 333, 333 in the above vs 1333333 which
> > > is same number of digits to count.
> > > 
> > > Maybe others have a view on this?   
> > 
> > Ah, I missed that.
> > 
> > In my point of view it might be either a plain number here 1333333 or simply
> > (10 * HZ_PER_MHZ) / 3 with a comment /* 1333333 */.

I meant / 6 of course :-)

-- 
With Best Regards,
Andy Shevchenko


