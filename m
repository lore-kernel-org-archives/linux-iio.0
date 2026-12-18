Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634959;
	b=nyRxYNXOIkED+7CtQeZ3NLCl5NOd6MMQ4zuFJXIowWh8/TkT023k2Zg/cXbjXXMeG0IV
	 aNd4gZMADFpD0mxN7No+5cEvOdZdZKRN8hYv8fRxw3T9wwOLcQbXU6dOW8fAhsJ3BzVg0
	 4++kI/9SMuMqDd3shDmAO/0cxKhlhbKsUbsTT45FGHrZ3gBDM5JYrMqO9Pc2Sk5BmkC+l
	 jEibe/fUy7CVCndXARDxmlpN83XWPOhXRrqVu8vFWuM+MKIZv3MS6k7u/GFlsxOEPG9kG
	 oLT59FOR54VbCjirB2hv6TWJXNM1kEGPrTcS8xClytYZdpndCKIYdBdVbZVwTrPQp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NQdsPfZLgur9iyMIJf0DzWWLWEzfRYPNu8WOtiaWTO8=;
	b=I7Xk9IUNyTnCIN76WKPI91cuGcAIas8x47Jdalhs+1vUJVvsgu3FKNADFxDJIZcTcBFb
	 IFlE6szpu5RZKdgBUmIcZu4t2Pnkux2F154qa/Gj6bAGLPCuEcnlxZGy360GR0ELUPZka
	 fhS66JKttHN9QMunrwK6bcO2RzFaPFywcPKrT6OkbHGMLt013tZq8mykM17TSntpm956W
	 NkNOMXKhcAsIFRdGDaJUWUB0+mYPjmc2dVCi8DlF9iLYn5jGecH6X9xTGgZeOZw2zG248
	 sjeElLHRDBlowpglE7HXkwCHPLLl7w2dvnzuGXbDt7JL7Vohz+/IOTbszNtMn9cgDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlnjaiF7;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CE6606A32D;
	Fri, 18 Dec 2026 23:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlnjaiF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634956; x=1829170956;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NQdsPfZLgur9iyMIJf0DzWWLWEzfRYPNu8WOtiaWTO8=;
  b=GlnjaiF7pEFhA/OvhChooJen+cowEg1FHV8JerGZTtFgmnhywRljRkC+
   +7FOyCz4/cm6bmro8BaosGRl0w3mhpkuPbyZsal18o6bdIR6i5JV7fIgz
   yc8+uwmJGjsbdv/9c43UERYCj2i6Yyiiv+pVURAzrjVLEQqfwA/ugTLNH
   24IwtjnazUeVSdNbFxQMjrIIohLdhcCcPWaXjqm/QHw1ok9Ap/E3WnmEP
   QjzfANdGP4OwPGtN3/Y+1yx7mFy0bo7UN8zY/J71gZQmpSqXVZniiOgvD
   C27/Vlz5Qb2YvIk33PM0qHQCcQqlBJfGQEHyj0DxHiTY5cDTXiCgds+sY
   w==;
X-CSE-ConnectionGUID: qhcmkatvTCKW8Zx9O5q7Wg==
X-CSE-MsgGUID: vy5ZfZHfSgKsKiY7bvN3Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6849904"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6849904"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:02:36 -0800
X-CSE-ConnectionGUID: e4jfTtpFQxaNkmJcTrHqWA==
X-CSE-MsgGUID: yItG4gi+Q7eMI/aKyfdgow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18310083"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:02:33 -0800
Date: Sat, 19 Dec 2026 01:02:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator
 disable at unbind
Message-ID: <ayW7h2fsPM9XVgl6@ashevche-desk.local>
References: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com>
 <ayWo9Z3M_zi_3ghE@ashevche-desk.local>
 <CANGTaSrZjKvmrJ=QW5KBid9yXH-D=+i2BTSsc2CLkFEGTyRJpw@mail.gmail.com>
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
In-Reply-To: <CANGTaSrZjKvmrJ=QW5KBid9yXH-D=+i2BTSsc2CLkFEGTyRJpw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 04:21:12AM +0530, AYUSH KUMAR wrote:
> On Sat, Dec 19, 2026 at 3:13 AM Andy Shevchenko wrote:
> > > +     bool vdd_enabled;
> >
> > Can we use regulator_is_enabled() instead of this?
> 
> I don't think so. It tells whether the regulator itself is on, not
> whether this driver still holds an enable on it. If vdd is shared with
> another device, is always-on, or is the dummy regulator (as in the
> warning in the commit message), it returns 1 after runtime suspend
> too, so the second regulator_disable() would still run and warn.
> 
> I can add this to the commit message if you want a v4.

Better to add it to the code when explaining the variable.

-- 
With Best Regards,
Andy Shevchenko


