Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.124.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251587;
	b=WH28Zp/t+kln8S2bq5Wks3jaU2XqRHPszZhJXZEzc7iLiZzijfXhodmmFcd8WBolxKNI
	 pCVlBroJrzq5aP2G9++hj691hG6AjVzN1bmrA1yFfoGiEo2biP9PgxiIGL7TvvnLCX1f8
	 mlsmz6kif8l3FKdC3x+ylRr5t2Bk/oJ+Tf2L3ZYMcpskvPp6unUy01uZOG5/QbbZTqaG9
	 6cljNcdNfSQ3XkVMK3eqDD0m8AgnOExFkcavkmVjabrVkkrYu6ALLjdaGXA2gX9ys3aR1
	 bO4JEiF5BRQIHEiWj7Cny4PZISC5IoFBidodJoNiJxHpIUU7AE5dhcJhkXpYHoXU8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251587;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=qNfWQErDhy1wgwuVpF9A4bFP114TEZ5jmzyhWeoqR9c=;
	b=ioKTUbCuyCkY5TfncaSpju2HZiMTaDMtAIIjgwWd89gzOJyTMawzkN1WfGdsu7rYOuJB
	 vep2KENMaT/xja57ArgfP7An3QJKbZ5QYTmfpmesd0bJRqhw4V8NLuj2F+5EipBCzmMj2
	 WfExlwTB+c2exAtZY3AyeLQvbwhVZzaJkGeOcTgNOpITuiWIHvQHOL/R7aocJ0NVgyHZe
	 Zsvy0AxI2v6mZhP6DNNklUvMELKokew7ZiC4gX19NdtP35jiv/BRndtjgK5JTvcZsQPMT
	 HtkjM4MFlST+6WJTyMLIttbxrtPzmrvhdr6z8/SxrzWjouqhi10q9v3jkLYVokhAk2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.124.17
Received: from 20.mo582.mail-out.ovh.net (20.mo582.mail-out.ovh.net [178.32.124.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71038606A68A
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71038606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.0.178])
	by mo582.mail-out.ovh.net (Postfix) with ESMTP id 4jp02L6Nl0z5xMw
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:32:58 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-fwrcm (unknown [10.110.178.59])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 6AD32C0DE8;
	Mon, 14 Dec 2026 12:32:58 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-7ccd8bbbb6-fwrcm with ESMTPSA
	id XJfsDfrhH2u5KzUA9To6vQ
	(envelope-from <ardox@axos-project.com>); Mon, 14 Dec 2026 12:32:58 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S0032556fe6e-ef57-4769-9449-22775aae72d4,
                    EC41BADA061CB7C1022A73FD914CFC8E104BB868) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:185.13.180.223
From: Adrian Arjoca <ardox@axos-project.com>
To: jic23@kernel.org
Cc: ardox@axos-project.com,
	bentiss@kernel.org,
	jikos@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Mon, 14 Dec 2026 13:32:49 +0100
Message-ID: <20261214123249.48423-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213184806.39863534@jic23-hlaptop>
References: <20261213184806.39863534@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 16283327406006790741
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGIV01KA/tcuqXMsTq+DM7ZhmSaBWP125RWQmbWSu5j1m2wBDqXVxvHo8496zJwwjhfkc2g16JU7ozXonQof3OvXDFFWsGqW1+SV84JkeWt+ssEnCLJZEd3Act84h3OVHRomJtau2GC9viNmDM7MLvEYLp/VVYs7QJHFYut6NSF/aauhjO6UAO017Q+51h0aR9f9/qP42hpZSIB1Ozwc+OlM0aeo4s+ZpGKoB2aszVUzx9rs0kIJhd1oLi/CcufRD1w3ISZxnd9yvFQqgyPsWd0CGQeeOYVW4iYrrBIaUr/CqyeRh8AnLvtQk/6+bxz4YpB6DoyKcfKqm8cMh2AjFA7BycSa+ckk7gce9BHpraolW86ffgXB8cIRRdUD/CizmFwz3wkFSVgUSE1+a5g0nz8stGhRLbQe4ZC0oCMroyS064uVaxzvjNekfvRABroV6ss3cXoGBnOL+yfRc0zmwXhf9mXopXs1FC/fPv/lBo6ITpd7zsY/b/W/AO+515sYIyF90yh/iN4XRUoL2EK9n9Cyf6I6WlthlaYz7nA/yu577pht/1dNVn/V7xAhfMNW6Gc0qrtItZ5205eF0Z2QzqMxjYp9jx2DFwibxZTQEGP1bHzPRAlhGuryLi8NGobBOaVGgxO3nMr3H4BSWgW8SUdYrJMWAXNeVcIeaKE443XmQ
DKIM-Signature: a=rsa-sha256; bh=qNfWQErDhy1wgwuVpF9A4bFP114TEZ5jmzyhWeoqR9c=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1797251579; v=1;
 b=Nsec63cxJ2TsUnk7xP9r7PNCU7cpBQxpYs9AYx4XQt7WpHpc4Hn+zJYP9HfwX0WKHZWEJ5e2
 9O2MG+WT0iCLo6AVcEEj+ArsZH7IMrvwlkIYbQXuVORx6Ubc2VRyC6DXORUouOlqqf8e4lCCT8K
 WrAUVkPe2VPBINSQ59rbOv+B+1VoC4WokUWyWB2J2ZZ0STtlyhI4+gc2iTpH4f2SbOwkBMq3/wN
 B+uC0bPrzrQashusIRuaSCCG3Ax0+pM6eVjjRF67Bb4Mtq30Llm1VpBgDCFWh5V/bNEZ17UsShw
 Y7Ea7y7FKXmWRhWEmRvM9QPUMWfnEpgNe+fG9X2JMBHrg==

On Sun, Dec 13, 2026 at 18:48:06 +0000 Jonathan Cameron wrote:
> > Proximity and human presence sensors can report out-of-range NullState
> > sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> > is uninitialized, and may declare either signed or unsigned logical
> > ranges.
>
> Makes me curious as to what they return if the sensor has full range of
> the storage. E.g 8 bit or 16 bit?  Do they just not return the maximum
> value except under this condition?

Per the HID specification, fields with the NullState flag intentionally
narrow their declared logical range (e.g. 0..1 on an 8-bit field so 0xFF
is out of range, or 0..65534 on a 16-bit field so 0xFFFF is out of range)
specifically to leave room for out-of-range null sentinels. If a sensor
declares the full storage range (0..255 or 0..65535), every possible value
is within [logical_minimum..logical_maximum], so prox_value_in_range()
always returns true and leaves the reading untouched.

> > Validate raw readings against [logical_minimum..logical_maximum] in both
> > prox_read_raw() and prox_capture_sample(), reporting 0 to IIO read_raw
> > and buffered samples when an out-of-range NullState sentinel is
> > encountered. Respect attribute signedness and alignment using
> > get_unaligned_le*(), set the IIO scan_type format accordingly, and add
> > HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.
>
> What does 0 mean if it isn't an out of range thing?  I assume
> zero distance, so touching the sensor?  Superficially seems like
> lack of reading maybe wants to represented as a max value (within
> the expected range) in the buffer.
>
> IIO generally doesn't carry status meta data because it would require
> significantly more storage. As such we don't have a great answer for
> corners like this.
>
> We could define a convention for read_raw though of returning
> -ERANGE to indicate out of range values. That would need documentation
> and might trip up existing user space.

Good point. For HID_USAGE_SENSOR_HUMAN_PRESENCE (boolean 0/1) and
HID_USAGE_SENSOR_HUMAN_ATTENTION, reporting 0 for no target makes sense.
For HID_USAGE_SENSOR_HUMAN_PROXIMITY (distance), 0 is indeed misleading
since it implies a target touching the sensor.

Would clamping out-of-range NullState readings to attr->logical_maximum
for HID_USAGE_SENSOR_HUMAN_PROXIMITY (and 0 for HUMAN_PRESENCE /
HUMAN_ATTENTION) in both prox_capture_sample() and prox_read_raw() be
acceptable? That avoids breaking existing userspace with -ERANGE while
keeping the distance reading semantically consistent ("out of range /
max distance").

Thanks,
Adrian
