Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850786;
	b=EWCxUga6u78DZmodHGvMCT2TNgb58NWy+neCNGmkrKVp6G0DsNBuErLYKoncyPkamyQ5
	 x8T+GboN64+uwuae71Bc8ER9ZjvSvRnG866vS0a56xcI9Pxe8xYK7h7k6JnfyWif1Tx6L
	 QgmcU77JB4veNfL+bTSeEeAz37EbajzCttLsOJqjJfrjxfj0h4Sp5t85ahB8kmgChWQK4
	 0MekK0m5OkMkNUH9pd3p0bd1qrrpNqH2KvBhdYZ9ks3KBf0FURQj2YZwinlnYv2UNoY3Z
	 T5GhqyAgoTdclrlttor3vE4I8tTxsLdSzWnlalupfijUNJqbxMWM3oZDOKDYWDc6iUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=K5hyIwGfbpETXBmMAATYLUPBgfsYAkuc8MKr8vbDgLU=;
	b=krYUAAaZTDM5tqqIZ2lwyqbd0iO+KCcBPgg06SMXmLnXWMnirxjL6yqpo2/Jab3FflIa
	 8AbJtRmLyggZJC17DJ+o9CvqOaBKV5iZwg5V5gSqT0BuTpWp8ed5UgNDO1KV4MITGvRTE
	 gQY7maczQrEkg0werQu2jw4j1b5dNszoWZ6WdcBRp+RQjVGOR1TeQw/FsuV7j8+qvjkVr
	 eWSLKfs/0ZRrz4P7u5earXZgN2CP5GWwj//PUcrzYZybV/61L/thQTgHIP33VHc8p0OA5
	 vc6dqbGDbkWUuiX2Feuf95/9yKAUmqfnwvO2w3FBKVyfz21gU1Aj4MlKgtRN4h8Dlfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PBmTsVBL;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6CA606A31A;
	Mon, 21 Dec 2026 10:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PBmTsVBL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850786; x=1829386786;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=K5hyIwGfbpETXBmMAATYLUPBgfsYAkuc8MKr8vbDgLU=;
  b=PBmTsVBLX0jMuZSK1liNwRAfhgGqYGvzi2wLcSROPsA3hpbk2RzSBXIK
   +z8lwverLSySIvoKIp3qMB9QXb+6m04YDGg9CTxNkcSpBteC/Kv6TGLOY
   41v1OGQTYaqLeKSOWmVt+xSmqPjq5zaSZo34LpLHIiPL40G4Bp+/8J7/f
   hhfhnFiGt/9baVRmCZJjre7g4l7H/IRCTi86cRvaZxq+MyqMzzq2GRTKx
   UQjUlnWWgESYQpdhcohqY7n29cOY/b9q8XxugFPw8BxL4p5DaKlF2iUDd
   yiVq1HIbnIL8FK/71Uyggmwnc75MF7Fy4prhlmrDP1vOML4oxhUzGH9oR
   Q==;
X-CSE-ConnectionGUID: BOLkImbSTu2t0WHmqk0yLg==
X-CSE-MsgGUID: LMzvtr7sS/GsZ+UndiaxRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6867649"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6867649"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:59:46 -0800
X-CSE-ConnectionGUID: EhUmaLN9TuyCG2avNT8IPQ==
X-CSE-MsgGUID: 2PBzpOWuSQyeKRPb1lh/rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20663377"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:59:41 -0800
Date: Mon, 21 Dec 2026 12:59:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, u.kleine-koenig@baylibre.com,
	siratul.islam@linux.dev, maxwell@maxwelld.cc,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v5 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <aykGm3oTfy1_UowD@ashevche-desk.local>
References: <cover.1797825470.git.akhilesh.patil@linux.dev>
 <f75ef280ee53306d084f19822934211c19e59518.1797825470.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <f75ef280ee53306d084f19822934211c19e59518.1797825470.git.akhilesh.patil@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 04:48:46AM +0000, Akhilesh Patil wrote:
> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.

Sorry, but NAK. We haven't settled yet the v4 topics.
Please, do not rush.

-- 
With Best Regards,
Andy Shevchenko


