Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292685;
	b=QkY7VFwWQuELdCViBuhM921vOwwIlB2zWdbkVNNnXDftYkrJjhjwYWqQuLc8L67LwCJS
	 g3NsmkskIdcMY1y+JcA1Ywaf6IAYvb6pYnYarPRATFtKbXU8UXZVRlceV4na2C4yZQRJT
	 ZUAfz8uGN2rO/IVuoyglcat8oyHo4CrjFtdF4HN/4WfVxLYV12xfCpT13jnyHFyp4JAkB
	 RszyCf+XFNJ8y3jBgNv1XR/Q6LJgMLi4tptHb/dG1XxGxGqyIMCZhFinlVZof/+hp7dvV
	 RqpF22S8OV3AS5Xr7bRlaV+3FOEvMi8ULNxDyOMBw/KVhhA/C4UAALXyXAXoe185hkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292685;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=QxIW021cwLk/OIFvBNMBzSN2Ue8gRxrTZ+RO2LN29jM=;
	b=b7x1trqK+z/FuBMy7Eu0SJoS9R52VPgpl0QIbF8/fdYEuQpEwLH4zcRXt3LyaGTBGaJg
	 hExHVO+CaoRoSatxoJWYR5s3eQLpyjtDxpCdPJ239rFc/XL1BJDK6Ng0R/+Okt2K7SMDG
	 rNES3u3i8sYAVhi6KvFuhPTgoLt3OqZ3G0fL+Jke6yX2R9RN1g+TGFlp6dKz5/3PMPNY9
	 0DHUMxwrDHonT5aQBVAkn40nxbeAb12Y+f+kAFgi6HZgRbTBh9AGT0lFka/oxCUOKcjbc
	 sqzFo5iUHOh9qIor5xKK1BzDjkCz73lESNn3bK/ea796ZTiWM1WBHnviXu+qjM0FsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RDKuT7yD;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E248A606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 10:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E248A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RDKuT7yD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796292685; x=1827828685;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=QxIW021cwLk/OIFvBNMBzSN2Ue8gRxrTZ+RO2LN29jM=;
  b=RDKuT7yD6zF9EVMpk17uPE4Qe/3FJCt9iP2vhjnQVgWh1I4J3eD3wCVk
   kCVTSUzm9Ns1BWYaEQgI2JL3yZ3hxvKSZov8YgrFeynzjoVU32bFCHzYm
   QIajy+hTE6u1VAAIu36KGi5GronljxeALzBe79QTOjggP5nBYJQmjnlEw
   YY4vome4YFeAE+2oE4/NmB+z7gkIn9/rPWW0nCabq/rrlCtB52hxmdQBD
   WRxX0sFn3TZ2hV9PBhlFhQfpOn03Tv540IFdgATIHJD0zn2mcVJiKtXdl
   o0JJCMjWXGcCLtnkrjWEibAHvDKF/BvpqrdR2hiVjIqbnBMc/pcv03oJk
   A==;
X-CSE-ConnectionGUID: TqlTN4a9SNG4ZlMs70gL9w==
X-CSE-MsgGUID: lmoOWFfeSfi0lnzkh2b41w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5263318"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5263318"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:11:25 -0800
X-CSE-ConnectionGUID: Kkn/qec1RV+9KAb1gnGxeQ==
X-CSE-MsgGUID: rfJJ03IxR2+9jGGl8n4Wcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13808859"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:11:22 -0800
Date: Thu, 3 Dec 2026 12:11:19 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: He Xin <hexin@hexin.host>
Cc: linux-iio@vger.kernel.org,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 00/18] iio: accel: add mount matrix support to 18
 accelerometer drivers
Message-ID: <axFARwOfqH7fq864@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <aw6hFoXfVr_Up1ab@ashevche-desk.local>
 <6F2085CE7673A4FC+586dfd8f-33be-481d-933f-7400b20fb9d2@hexin.host>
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
In-Reply-To: <6F2085CE7673A4FC+586dfd8f-33be-481d-933f-7400b20fb9d2@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 10:23:26AM +0800, He Xin wrote:
> > So, have you tested all of them? What the hardware platforms have been tested?
> One board: stk8ba50, the driver this series started from, was tested on that
> board's tablet.  The other 17 are compile tested only - allmodconfig,
> drivers/iio/accel, 71 objects, no warnings.  I do not have hardware for
> them,
> which is why the patches are kept mechanical and independent.
> > This change is questionable. Do you play with DIY boards and add locally
> > SSDT or _DSD to provide mount matrix? From ACPI point of view and based
> > on the comment I gave against patch 1, this requires a lot more information
> > to understand what's going on here.
> 
> No, this is the board's own firmware: the DSDT is built from the platform
> source tree and shipped in the BIOS image, there is no local SSDT overlay.

The question implied was that: Is that firmware already in the wild?

> On the ACPI side you were right and v2 missed it.  The next revision reads
> ROTM
> first and falls back to the "mount-matrix" property, which is what that
> firmware describes today; the fallback is what makes the tablet usable now,
> and the ROTM method can be added to the firmware later without touching the
> drivers.  I am holding that revision until Jonathan answers your question on
> mxc6255 about moving this into the IIO core.

-- 
With Best Regards,
Andy Shevchenko


