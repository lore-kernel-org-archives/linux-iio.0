Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.33.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741600;
	b=wdNqMEAct7O/0opjC20YMJoqCSqkFjNhYC2ueRtzuceRfFDgqcr+g3uAcSliaEU1JSlO
	 qIDs/KYhCVpJGYXn9Foh3/rgC2CBWPB0W9iZq6z5FP1SlRvA1sv7/xtdZMfBea+S4HmUS
	 huGMdwvE+nnqUO3zXlEIC1aAnFQTgv7SaLpleHekrB0tc64l9EYIAjT5oUzOteMWG9foG
	 zEGBCG169OXSlo+dtHayEXmYObnP0A8CRlzD9dsSKK8ymOsLwEJHFvD8FxVeUZM+pak/Y
	 Qf6DN+C5S5hRQODDxPWhhInFU7srK0h5DLR6OTli/RxZtsxnTm1H9jwVPAFx1TT3W4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741600;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE:DKIM-Signature;
	bh=BNqWuNMS8F+WZ0zS+uZlYfUjhMVr9KqXpzjuWE8QDtQ=;
	b=YJqk+KViq6ImDMTiSDjRlw8g6/Eg/4JXUQlIDn4PwEK2jN3IGjXMWT0xh6XBnrmQupjs
	 H86gT9qaajCAQuq9XX+jhSFSjoOoTFbR4QAXoP3DJD7eVa1dRfJwkCnnMWwc00fp4pFwB
	 Vf/OHeavAGyuW+A9KnHosOvOdt6XKlC6CZATC39VE5tiAbVE1PUTqDrmIqkPZHIXEbNW0
	 4iL1OOgiYUWZ2036YZzmvKeT3O7lA99yyPR4TWpuh4IMXa40M/BRRvipRauCd7MAXqoIS
	 FrSiQOaGr5q+TYtKJcLCDrUVHSMX5offHZAbm7CuGu/GzQp+an4PKYaeAF/MVAUlObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.33.202
Received: from 13.mo561.mail-out.ovh.net (13.mo561.mail-out.ovh.net [188.165.33.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C48606A684
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 18:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C48606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.43.163])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4k0b4S1lC1z60BR
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 18:26:32 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-q6slb (unknown [10.108.54.171])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 1AA0980191;
	Thu, 31 Dec 2026 18:26:31 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-5ff4cb4fd7-q6slb with ESMTPSA
	id HBMXMFaeNms/HQUAmCtBqA
	(envelope-from <ardox@axos-project.com>); Thu, 31 Dec 2026 18:26:31 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S0084696b617-b1f2-496f-9527-4ea58e4fbfcf,
                    E1AFDC45E35E22F67BE3F86402259F9F462CD13C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
Date: Thu, 31 Dec 2026 19:26:46 +0100
From: ardox@axos-project.com
Subject: Re: [PATCH v3 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and
 harden hid-sensor-prox
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-Id: <MW9XQT.20S3C8NF0LGU1@axos-project.com>
In-Reply-To: <20261231131900.381a36ca@jic23-hlaptop>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261231131900.381a36ca@jic23-hlaptop>
X-Mailer: org.gnome.Geary/46.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
x-ovh-tracer-id: 11409869659815078460
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEtvDm7JD1cEPJvkxWodUGlyehI6HrYrz7XkH7TGqbdO8J2sQIdyXnMRbrh/+LdXN+0hwHVR3Rj2Z7RHc7gWqIYRAqDwZJg44/w+43HS811LtJ5DgdbSJazzgK7JSf+rojVnFr1oGmtYvDrCl+GuUGUooOh2mY7iNVKptPCkYpXr8iL4q8AUl77I8YHf0uV/h/46qEDPN3GM9rpIKcZqr8/7HMjU7wDJ1mNLbucCqb2xhhYb3/0lkRAXwHKtgxkOqE7hJ+E20V0NzuTb8B7LZB9rKBOt1dRbe+4oEoVbbVgNg3SlT8yiOviIQYU2/Xac/C8WsV++DcOVPI14OoFz2JvODejT/hefMfrLjfi2ajd4kt8q4TTyT/ppm+GxFA0C8pWk2y/XcjNhY1s/CdFgQ0kXrZriXPsdvfKvg1sqU6eWCxQ+3NkFiBDrAoYah5cSc3wZBiSQ5nT4olYYJ5GkKRqQHN5gTz+5LUneWXFgGq4AZPjM5OmHBmRJCBolJk76UeUXdiQfW9W2MjH1tOTdyurBHVzBjcreOQrGLhEHaLb2bUpACLcw305PrRvFD2gd+YcJQjxyTGmQ9H42eMCITH93IeTjluDgT0yNPaqIhLFyq/z2w5IsVWRWDlPqIJpeg9WJZ0vibu/kBB0ZmLSVmGUD8RuSyxOSJaWU4+lzciHWg
DKIM-Signature: a=rsa-sha256; bh=BNqWuNMS8F+WZ0zS+uZlYfUjhMVr9KqXpzjuWE8QDtQ=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798741592; v=1;
 b=FkBEyzf/iY8rIQ74w84phV3QUVXoT3F12Y7Dt1G9L3oCZJ1HB1CGHjTI6O4oN2m86T7VPtYD
 xUUfyA9k+GCq5tEM9YJfRTFAoRJ7J/Cuw6wWZ5H9ye5pw9vgFj23GGDBqw8Gva4czC1QafscXl7
 jXZl4m+e3rXEeBaYXz9IZij49Jyah9nV3mUIUKRWLuXLYtmpTWEXVj2sCSwerSvpeUVBiVUj5Co
 iZnY5Loi4cmd24nmrbvvjFbYg4d/VTwwAbW2Yh1oW2PlQDwmtrw5blI+xViDzVlPsTEnMT6Itdz
 W2SFsz8v0blpocb8SvBOsenH9AR2su3ajbPYmhVBaNyzA==



On Thu, 31 Dec 2026 13:19:00 +0000, Jonathan Cameron <jic23@kernel.org> 
wrote:
> 
> The discussion on v2 and how to handle some of the values needs to 
> resolve
> before this can move forward. For now I'll just take a very quick 
> look at this
> version.  Right now the scheme really doesn't present the data 
> accurately at all!
> 
> Thanks,
> 
> Jonathan


Hi Jonathan,

Sorry for jumping ahead to v3 before closing out the v2 discussion.
I'll hold off on sending v4 until we agree on the right ABI.

Summarizing where things stand based on your comments:

- Patch 1/4 (hid-sensor-hub): I'll split the refactor (no functional
  change: `field` local, `ptr += sz`, inverted 
`!callback->capture_sample`
  check) into a precursor patch ahead of the Ordinal 1 / NullState fix,
  use `for (int j = ...)`, drop the redundant `if (!pending->status)`
  guard, and keep lines readable up to 100 columns.

- Patch 2/4 (Shinetech 3277:0059 enum fixup): No changes planned.

- Patch 3/4 (NullState sentinels): Agreed that clamping in the driver
  loses information. Exposing a dedicated sysfs attribute (e.g.
  `in_proximity*_nodataval` / `in_distance*_nodataval`. Happy to go
  with whatever naming you prefer in IIO).

- Patch 4/4 (presence threshold): I'll drop the hardcoded 1200 mm
  default and rework this to expose presence as an IIO event with
  standard event threshold controls, while keeping the logic to
  read/restore the threshold across power-saving and resume cycles.

Does that direction sound good before I start drafting v4 ?

Thanks,
Adrian



