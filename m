Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386674;
	b=ROFzfShdKj3V5zZIgkchtLOyordve/ns9yaD0Lx06n5Xs6MIP3dPcRxiXfenp+mx9b56
	 Hgkspn3Ic9lSW+PGxYCaJbxYnY9FyDraVzqPDCD17dAeRzws+bGIxMBasFdgcs8pOmrjt
	 9N2mVA7wSGx7n2mnkSJJw3eponRgMYBug10EkdDSeEFu/CKJYPfRzkDg5lX1bmsbgLjlK
	 ERaDLyYz/eEtL+y6nCaPy3Zvexs7ofQvOYjE35M1/NP42Mr+LMTrIgKWAaJny5Hvg1adj
	 8m1W9Qe4YhTKf+6Nt5gkkhjoM4JSp49YepdIXuIZa+dYMf3fyj1F4n+MUBvOv3jX13g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386674;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=vNJ/wz/ToBdJ7iZvUN+q/wdVvWI1nThhe0riu4Qyy4o=;
	b=L4r+1pDjGlH2gN6eNUi2AluwcpWVDZUO7VDqkxN2xguUJlp2SsVko8y9oMV8gIK3lcjz
	 yteJSHDH2yADS2WvrpVBve0AX8Fqv1QQSXtR66KOwqT2qwYsOJEsl9WoW69xt86MX1gqz
	 TnJ65cXq/KsUAHWVAoDRBJ/tg7LfHq19G9s33VnDyIlV7zkb4quLICgvfSKGSzZEbXSG7
	 d9icLXvjGkZsp9gr2GUBjw4OwblE5IFRvRWwdRr07LS7ohRtsmGNJvV+dETjIbw7KXzWC
	 +SBrUX7J6bucA3J6dk/+DN8DCtY5NPOTvtJZYUWOqb+xBod6est9QocX/tZn9Vc4Brw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqOeIoJn;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1475606A333
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 12:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1475606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqOeIoJn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796386674; x=1827922674;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vNJ/wz/ToBdJ7iZvUN+q/wdVvWI1nThhe0riu4Qyy4o=;
  b=NqOeIoJn7PHj15PG8iuJcMu6GEQf2tTbvhZ/4gFk9Hv0zhH9uaqUMFEK
   nphZoHx6kT+pQxX9L/hO0UFaG1piunYgjvptYGYxl5AEjYuf+llSSFUq9
   gX4dQFZ2MnOcLuaJEjhXhgJuGnF4OIEgSzZya8qB/ExlLJzU9qade8CK5
   P0m63Jsr5mEiA4glsvw71ymK7QrhdHzUeIc1yZQ4eL8HKypiaFLs6N8cy
   BlWyaUKM2DeGipt3g6Vh1U+oTr7cITxAj55+00X9Thy1bGzdIvbTm3yNU
   ucvpfVVDN3Ak5r4RWg4U0VW0W0LopQZVzoBz+DojXlEsTjN4iRCIU+FXn
   A==;
X-CSE-ConnectionGUID: qqZh7t4sSqSiAMgJKyQ/Ng==
X-CSE-MsgGUID: +LSTTtoaQQCeMQ9TeKmZFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5377707"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5377707"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:17:54 -0800
X-CSE-ConnectionGUID: xVoNqhPeT6aPcELr2iYtKw==
X-CSE-MsgGUID: T606YOnhQoqzGRtgUptOvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14547411"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:17:50 -0800
Date: Fri, 4 Dec 2026 14:17:47 +0200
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
Message-ID: <axKva2BMMGLJwnHv@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <aw6hFoXfVr_Up1ab@ashevche-desk.local>
 <6F2085CE7673A4FC+586dfd8f-33be-481d-933f-7400b20fb9d2@hexin.host>
 <axFARwOfqH7fq864@ashevche-desk.local>
 <05762C6E94144930+3fe25162-a8b4-4336-9d6b-478f3430caa4@hexin.host>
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
In-Reply-To: <05762C6E94144930+3fe25162-a8b4-4336-9d6b-478f3430caa4@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 10:46:47PM +0800, He Xin wrote:
> 
> > The question implied was that: Is that firmware already in the wild?
> 
> Yes, a lot of equipment had already been shipped before I took over.

You should have mentioned that in the cover letter.
It's unclear what sensors are shipped with that property in _DSD.
Please, provide a list in the cover letter as well (ideally with the reference
to the actual HW on the market).

-- 
With Best Regards,
Andy Shevchenko


