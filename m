Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298968;
	b=Ww8ftGCjDpWSfRS5QjOu0ysCiesVueFmRpForF+YRZI1qHe8eUJ5z3lu4NgMrdZeYhmK
	 Eh9T62EWB9E2V1BblSAavy/0ovobPJpNX7/zTTJ8WTNfxOGZu93ME+VKo9GSP/qtoXU7l
	 lHbfCZ0LhgafSLcfcKwfkWGL5vovro0EDmxzFIUe7xOTxp/UK/C9MGUCXes9U3m6P/jcJ
	 zUdQiAsOtZl+fno3QX/K8y5Vqkp7c1faNTV7zUxnKJp73BK4LE1YJJi+45jXCADkkYIof
	 FGsz+iqTC/daMcsA6znLU4bY69oLhDEacSsWty/AUs8VDZnEOWyTGYxQoEPYmuRZYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=ysvG6BW37HnKGuwd3bg3ioprogGREzB+EzCY9vRbiLc=;
	b=Gzv70oJUqlFAlRIJJtngEzwlDAzDytlccHJSbGa1eBZWPcRcwTk2QP2dwGx2mBottYiQ
	 UT+XFxIA5ubFiNCIxomZ1L98JysLwGXukJVGamnCmrA5ORmlvsMWv0TCF6T06vxfZUwio
	 rdbNaOfpVYkMRvF3JuCK+ffcHmgd0hdSo2PPvTVK/faa4ccp6WrdQM/XVXSPdA1VYqc2g
	 yJ5Ts6Cg4ayUp3suqFUIGybmHCO0Q+ONvyq08TOlfJPIgEmgud2cH985qrCnvWW42iKKU
	 QCAvLVUdlpx6EN5kCQmANopk1dUY+GUi7oTncgm8KvcL9fe6LeBO6LjAgucmxxnQxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T8dJX59S;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2EA606A32D;
	Thu,  3 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T8dJX59S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796298968; x=1827834968;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=ysvG6BW37HnKGuwd3bg3ioprogGREzB+EzCY9vRbiLc=;
  b=T8dJX59S9NFpD1U13LTc3rKxP0FkHFZXtLJ7t1hCm2QSoBh3/npUNkAH
   7H1us+C7u7Ag9YgaD9Ry7xBFDdAcn7q6Xd9Z+rH2+eFk28/CHadLcf2sa
   JPpAV0kyN340ls/9infjp6MCru/i0HjoD679tBZyNEk8AH9yciwV3kFw+
   K7Qn5RSWhOxJw+/QfjoAqDy8gf4nlz2264rmWt1OW9Eq/eJgiNcQwEcRk
   aM8Tc11+F2yjYjHqKaDkLtt3Fj1Kiy0qVShwgdWAeU45+pqJtje2s3vk/
   Ba2dy6Aju2ug/slzVQYPqWgmOjm1vBVzd9hlHXSXN4vUbiXRDz+lV59G1
   g==;
X-CSE-ConnectionGUID: OYlftkA5TFKMFBEZWiLQSA==
X-CSE-MsgGUID: Jwsf2U/yTyiKTM5pPzyMoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5228273"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5228273"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:56:07 -0800
X-CSE-ConnectionGUID: I9P+m/hORLu8l5czNc6QKg==
X-CSE-MsgGUID: x5fVy3BXTKmtDOwpy4e0XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13995648"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:56:03 -0800
Date: Thu, 3 Dec 2026 13:56:01 +0200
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
Subject: Re: [PATCH v2 02/11] iio: adc: ad7887: drop platform data support
Message-ID: <axFY0QJLgWCZ4M5f@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-2-0fd64abe73f4@analog.com>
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
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-2-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:34PM +0000, Nuno Sá wrote:
> There are no in-tree users of struct ad7887_platform_data, and the
> driver works fine without it. Its only knob, en_dual, selects dual
> channel mode, where the AIN1/VREF pin is used as a second input.
> 
> Drop the platform data header and default to single channel mode, which
> is what the driver does when no platform data is given. The dual
> channel code is kept so it can be enabled again should someone need it
> and add a firmware property for it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


