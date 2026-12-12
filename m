Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072694;
	b=tV4Wr2ETDfj4/JNAwGyt8PwIDvT6BA3h0qhHYdxg+PRXglmdIGUG7/zRe7JB3LW9uo/R
	 pKrx4pQGId+jpq4rj15Uy105J5maLYXh4/o8sU72O3eiOsjzRihdV1jLZqaw/OW75Hp98
	 NkGSyhLE/yZTK9VbyVoPOMD0C3D5MCe+2ZNTYgzK8XLJ9qDgceO5F8cLXr0Yb3trRQm6W
	 pzn2Wufaw67XtW7GU0PGFMcb2iAkQeyUgezdjcNlNJKyeDgsjMtgLcZlpUn5uCMlVvnnf
	 4djfmdTq40hVN1kgbI5V0eNdgwH27DYWYziMH5SlvPmoRONTND5/UDMC5K3tSV4OCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NvT81EiyyltXzyMBVCB02H/HRnu1HXVXf22HQcmKNzM=;
	b=p8rzcl3+fsbCzkxN8TrEVwhgFDe3zBCysT2mksmd5w2+n1ZAtV3JkqMvHbkykdU+33I8
	 /oryuBouezCDf7tutSX7kckULo07z8a7hN9xJWRnjiLBGxZn39onzCtySrVRaCKGBdj34
	 /WL/Eow3VCxeNqMsDWp80tHqSbEpIb9/8vaUIZJEyHSSGHQG7f4zB1fv0XJCiVQLJlsKQ
	 sbbyUJwnJvzEVvshRRIt20GBkTrxv4C2ytu/oB3wSHIHvK9YHP3zOeYiJOy50+qeKU18O
	 FhNaR6Sa1C3PDUUZ2lrBIEVl/LggyCmBJMeoWAzX9xDAHzXNTd26GzfODbRKrSrxj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HKM8pVrM;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F423E606A329;
	Sat, 12 Dec 2026 10:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F423E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HKM8pVrM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072694; x=1828608694;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NvT81EiyyltXzyMBVCB02H/HRnu1HXVXf22HQcmKNzM=;
  b=HKM8pVrMFSDIg9vfK4DzNe4TTGrBvq4R8vV6mX7L/d+cKyUSbxbYLR5M
   uc9zvIPjpb6wPqZfUz800bKOvEMQrH+e3uUzhpizSfSkez8WLUvClCyP+
   pmrdGndED047ALlRf5Jr8T2llvfrnordia0zgUiGhi1a8+EgRwyHPbGFd
   V2expcDwSPl6oOz3eanzZJaR7o4ijGMol+uhW+FE8VdFbpiRL/zOKFOCS
   20UHtKdb6zTQZ97hPG9dE21aqbBKXXWfbKNIfledrQDDHkmO+q07DmXnS
   ZNXccSXmU26XlUEIXLlHYcnouj0PRQugZp8IMpUH325tttSzI4AwlFRP6
   w==;
X-CSE-ConnectionGUID: fzSngkzyR2Gn5zHlfLS0Gg==
X-CSE-MsgGUID: ZOJBKUp0T9K/3D8042azdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6009100"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6009100"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:51:34 -0800
X-CSE-ConnectionGUID: wPdgAr8mRRSgkWM4XbaJnA==
X-CSE-MsgGUID: BSs65uBUSh+iQdWaRbnQyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15863612"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:51:32 -0800
Date: Sat, 12 Dec 2026 12:51:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable
 at unbind
Message-ID: <ax0nMf1CNgd6V0ac@ashevche-desk.local>
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
 <axxsep5o05LiSv3S@ashevche-desk.local>
 <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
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
In-Reply-To: <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 05:26:03AM +0530, AYUSH KUMAR wrote:
> Resending as plain text, the earlier copy did not reach the lists.
> Sorry for the duplicate.
> 
> On Sat, Dec 12, 2026 at 03:04 AM, Andy Shevchenko wrote:
> > Same issue with the commit message.
> 
> Will fix in v2.
> 
> > Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_enabled() call?
> 
> The driver predates that helper. I can switch to it, but on its own it
> does not fix this: its actions only disable runtime PM and mark the
> device suspended, so the actions registered before it still run with
> vdd already off.
> 
> > Okay, but why can't we simply check in ads1100_reg_disable() that we already
> > suspended and ignore that?
> 
> I looked at that, but I could not find a check that works on both paths.
> pm_runtime_status_suspended() is also true before pm_runtime_set_active(),
> so if ads1100_setup() fails in probe, vdd would stay enabled.
> pm_runtime_suspended() is false once runtime PM is disabled, which has
> already happened by the time ads1100_reg_disable() runs at unbind. And
> ads1100_disable_continuous() would still write to a powered-down chip.

You may avoid that as I said by moving setup to be after PM, in that case PM is
still enabled and only what you need to check if the device is suspended
already or not.

> > Second point is to move setup after PM runtime establishment and wrap it in
> > runtime PM get/put calls.
> 
> I can restructure probe that way, but as far as I can see vdd would
> still be disabled both by runtime suspend and by the devm action, so the
> device still has to be resumed before runtime PM is torn down at unbind,
> which is what this patch does. If you and Jonathan prefer the
> restructured probe, I will do that in v2.

I didn't get this. Are you telling that pm_runtime_disable() calls
_suspend/_resume hooks?

-- 
With Best Regards,
Andy Shevchenko


