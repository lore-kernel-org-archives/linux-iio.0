Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762189;
	b=PVT41ndCCWImA+HLwSZtaV8uJg6vVwElmXa4YOJtaxcesYgLk6c+03VpCulhyG/5jeF1
	 BtA4jVR8ewHDOysc12TvtXxBdZH/GkronZLVkVDGpUJMgEkv+vQf6XMMDEd2GX64ikliD
	 jRBu5ZXaXgnWzD2gWSm3mPBHQvaVi3OA8Zv1+oXjLZRMmRFJUWS0WYJ2UJzorJq5mSOQ8
	 y0EVixPFV127oixQvAvnvN3ZxVbBQvpYRnH5yO5nVI+QOiODjdKvGhAGqNeUcKiPbAATZ
	 sOj6CHeRs4FLjnJWA0nfQ2d1WirRwdk0nL2PEnVBmzPPiUxX04n9hCXLx0sd4y2nanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762189;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Z8r9ndefdecgZ/i36TUCos6wnoMHAHZFnTdXI9zuryk=;
	b=dwGD/tH279vZu/Sikau1CoqQvNr/ZoiSGmEPMmc+XadrL18YtKqPEdzdtksulEuRE+Yu
	 rcryR47qckc+95BgOIDszPr+AvtqgRHWIkD2KdUl3ghF6ixqYqiPlo8OS24lX3FzneHsK
	 pKSoJxmwi9mvNKxISpjKSbDOC1DPgvZxkv1PbgL9/gRT8StpeybCyHmt2kkRlVLk7qPiY
	 gam86mBAy/jfqPcX9hafUzgbTzO1LiPrSU7WRS/U0LQ1Ih8VD2yCJgVvCgMWS9tF7iTdy
	 vsGJ6uFYxHv14dQq3CZX6IbstvelsKoh1XPpyqNa+V+d/xWpXJHnvJH/K0GrzIa73Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=chW6adWo;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBFE606A31A;
	Sun, 20 Dec 2026 10:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=chW6adWo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797762188; x=1829298188;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mBAFsXcIHli/hNgMNMNZSpEs2SyXWiZTlyTLFhc1sHY=;
  b=chW6adWoGrM47QFmrYYIta2wdV8zCrezVasifyTI+RMAWLvlnlfmf/dL
   J40knSAA28kfGo9roopXbCpfXKmdpJx0kGDJNmVVtj9lbKO8ODplQ1tfc
   4rgvNkTm4z6opDastqd+7XAKyWMWbO9V0BKfrQcW/ZVRbRBhTOada5vHF
   8s/C9n0RSgYa5kaynqlw8bkreiAs7cX346M+Ti8KFeR8PMqp+qSTJxO/y
   F1rkgT/A+rfCqxmai2FYrGSUIagj7d0j7Doia6QkDykabqv8DKgKn7Y1f
   OWHWWb54Vvri7Md3mQEVUMDwdhq34IPjVdhyTrpYr+Z8DfC4kMC7SNUZW
   A==;
X-CSE-ConnectionGUID: z81Q63nTQO+b0DpT2IiU0g==
X-CSE-MsgGUID: Vv8Xd0eWQRSTizMttQ1PMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="203288"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="203288"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:23:08 -0800
X-CSE-ConnectionGUID: jmr/DmVuT1qDxcOLIxojyQ==
X-CSE-MsgGUID: dYF7pmAMTo+cuYLSANStQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="20419782"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:23:06 -0800
Date: Sun, 20 Dec 2026 12:23:01 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/3] iio: adc: mcp320x: Group supported parts in
 Kconfig help
Message-ID: <ayeshfj7tsgXWkq6@ashevche-desk.local>
References: <20261219095752.9193-1-me@jakkapong.dev>
 <20261219095752.9193-3-me@jakkapong.dev>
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
In-Reply-To: <20261219095752.9193-3-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 04:57:51PM +0700, Jakkapong Saksrisuwan wrote:
> Turn the list of supported parts in the help text into one line per
> group of similar parts, giving the resolution and the number of inputs.
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


