Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606875;
	b=F85PJWZFdpJS3hkUbkVUeex4vre/k5iU0ReEE9nuLaCXgXXC8Ho2BouldNuQ93qCXznk
	 lvt4K3SHwjfwUm2XyPmF6zIzwA/BMVLjzGZCJL5LZnebU0VBcoROkFd32z138pXhFI8zY
	 arQfIh8nwxM42UdLmnJUwa5fYUDeqLyIQPyxLeDpzfMSBD3SlHsleydI2ej5z5C4uePrA
	 M7UqMulrxwNikRmyHtT9bSyKildL5yRedz5Nn22wf0kLI6zeUfg3vlmYQTDx2hy4N5O8m
	 CqzaeQoqim0qFsNcJ/hA7hn5D37kN49FtsO7BTlHOjhT67cH5VygF/fz0IajT7F4ZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606875;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UJ8BD3S+MgW9X2p1Gnjdh5hFmQVEFg2LvlGcHSFDJEk=;
	b=viyV5ceD12ndNW0r+dpr5pey8MTRPuiwGkpBpvve1dh2wRGjm4qwksHFRwJ9l7ePsLU1
	 VqEVABd7TF99GoqcQvSWXJqTy1UZEZ3rd8VvjqyloA5jnc52craJ8OuIjuDjqMTdlWSrN
	 0ZHqhIf7YBpTHudldEk+VgA67OHJte82nnNAdezgMpFtVL6iIsQJOJ3SFXwY9qPdnP5v6
	 /Uu/oPn07nKzu/k+l8d+LqmpGC2aQP6LHzr44MFGpuHJoKkpKL3T70Aw9ekbitF+5bzGq
	 RrSN4QXsEptL3b0CETjcWeQe9Xn9OCFRbaJM77mo7a28ZGPyfkgWcPxRvUT+ZOnS2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IcPb4q6N;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZAYh7H9B;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA5B606A6B4;
	Fri, 18 Dec 2026 15:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA5B606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=IcPb4q6N;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZAYh7H9B
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfc0e3322535;
	Fri, 18 Dec 2026 10:14:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=UJ8BD3S+MgW9X2p1Gnjdh5hFmQVEFg2LvlGcHSFDJEk=; b=IcPb4q6
	NByA9bbpDksVvq0YmJZv9fgAIURJZsMXvlPi0gdrM+iojS8r+VrwsRP1uxEke5R0
	kAuBhVhui7enOLrIn1dZQupjXPtRQpU5YkyU03YiLVtICxRGUFmZcfehPtN0QZvU
	CpBpwqxVxraaBw5VuOPV8b6RxZZPWnEX8PfSKagfZLVEDf2s93uCKlSxf1TY0iTF
	Fbag+EpKIqgRuwRcY5dghPw8/C0aTLVnQnk4IQImEIytiRcgbNAlt8RzvZ6wP3YC
	ewDncu0z/+Pm16z4Zo+QmPAHicxsqe4Kj2//9+Ro7UvRlSsU83Rjof0Q4JHjeNs6
	62wdujtXgITUjqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=UJ8BD
	3S+MgW9X2p1Gnjdh5hFmQVEFg2LvlGcHSFDJEk=; b=ZAYh7H9BenYDV2sGgv3U4
	IkncqTP9PKCkuA4armc73U5Y1gyAqjxG/WhHO7fH4dM/edo+rkg9rtseXJPaFc+7
	q8AE5xWA45OQbNPkr3ld4PAWFrOzxokci0ESFHaM5+u4VzU1MOFs/kH/Q7cxEsuF
	8W8IYwDWtR3URfCt/7Ij8DWkxw9DH9q4JsXwE1xjtzP/7KJUU0O7qS5HrTbE+LGH
	Q3auVWAFs2nrmqkUNiAxswaz3HoT0Eexlt6Pf/1AKwSEiRAuF/BBsuEVzexJgXBk
	EmGGGEX9n/NmtsrzEJjuko/Mc/wTYz5pU4+kwRBe9fAtN/XrltbXJW/syZN6wkpw
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2gmv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:14:30 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFETFk032928
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:14:29 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:14:29 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:14:29 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFEFx2011156;
	Fri, 18 Dec 2026 10:14:17 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:35 +0100
Subject: [PATCH v3 15/21] iio: adc: ad4170-4: Fix channel count with 15
 external channels
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-ad419x-release-v3-15-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ana-Maria
 Cusco <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=2170;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=eF2bi3JEYaojf9jYtsTO4gNkISTKKdH8JWV23GAqBU4=;
 b=kbO3APn9MwscLrItEBxzHmrMy9iPx5th5GJuZbSOHeTnpwr7pWpJAWR5+7HdgOusKrtXmG4XO
 8xfAX7KVF1PA4BnLGpdL+qf4UpO2HtOAIwontZZve9bvKI3Kt9/dugm
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXynZsVcCMj+hk
 Wro8VhL7oSd1XDk9+AXdBBjvGI2Z7Kx/W3nYadVolR10xmBP8BRcWzcq4+tSP6qILnqEm50WFjX
 8HeTB6nAPImEB0S1tUp3lE0TcqA69SKdK0TQXaWPSr/UkYBe0Vid
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254dd7 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=x1__GVx5WxJTVGQS6gUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Vd7EMi90zM_0CJLCgmkzgDRWkJeLed9i
X-Proofpoint-ORIG-GUID: Vd7EMi90zM_0CJLCgmkzgDRWkJeLed9i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX9rpAAuQ0fMO8
 Hm1E23pVoCZ+IU030OPqLq9tTfDW46QY6IuV5iiYqqpA4CCFibqpGc4B0gCL10IH0hLEUsbzfkG
 y+tWX9cMsLThRDdvmbBgpK/7OdKeH0FQD20pnzZcKaFpZclwoj1fIv+RMDF99tnw0Qi5HqogLSE
 bFOqUavDJh62X51nR7cj7DG4w6X0dtNoPjl0mXSiHkfJ53C3zkrrfHhVfMamS1nbpONbSs2W9SM
 Wcl6SXuQ+7wwZee6tUpDTz0QwvODvCowUXJqSLCU/OPHmxl+ah2jf/SQyYVa+d7Bb3+PM+g7wF6
 9gRgs8e2fsOBiMNGHR4A9bb4mhhSMmEBws9/gTBoUEv1gIawhULRsJrwME7fP2dCNRBz8glibBL
 FRbECqyAqKqvj+NQtkkP/r6pLjbgaVqt3fJLmVJ9FLT3WiNuFFZBPzKgrEC7C9pTmFW9td0HpLx
 68JsdfuR3stdXOwEWVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

ad4170_parse_channels() decides whether to append the temperature
channel from the child count already incremented for it. With 15
channel nodes the count reaches the 16 channel limit, so the
temperature channel is skipped while num_channels still accounts for
it. The timestamp lands in slot 15 and the advertised slot 16 is left
zeroed, which duplicates scan index 0 and makes probe fail.

Decide on the temperature channel from the number of channels actually
populated and derive num_channels from it.

Fixes: 03223844b8f2 ("iio: adc: ad4170-4: Add support for internal temperature sensor")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 803084723e35..b08349e9da9c 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2373,9 +2373,6 @@ static int ad4170_parse_channels(struct iio_dev *indio_dev)
 	if (num_channels > AD4170_MAX_ADC_CHANNELS)
 		return dev_err_probe(dev, -EINVAL, "Too many channels\n");
 
-	/* Add one for temperature */
-	num_channels = min(num_channels + 1, AD4170_MAX_ADC_CHANNELS);
-
 	chan_num = 0;
 	device_for_each_child_node_scoped(dev, child) {
 		ret = ad4170_parse_channel_node(indio_dev, child, chan_num++);
@@ -2387,7 +2384,7 @@ static int ad4170_parse_channels(struct iio_dev *indio_dev)
 	 * Add internal temperature sensor channel if the maximum number of
 	 * channels has not been reached.
 	 */
-	if (num_channels < AD4170_MAX_ADC_CHANNELS) {
+	if (chan_num < AD4170_MAX_ADC_CHANNELS) {
 		struct ad4170_setup *setup = &st->chan_infos[chan_num].setup;
 
 		st->chans[chan_num] = ad4170_temp_channel_template;
@@ -2413,9 +2410,8 @@ static int ad4170_parse_channels(struct iio_dev *indio_dev)
 	struct iio_chan_spec ts_chan = IIO_CHAN_SOFT_TIMESTAMP(chan_num);
 
 	st->chans[chan_num] = ts_chan;
-	num_channels = num_channels + 1;
 
-	indio_dev->num_channels = num_channels;
+	indio_dev->num_channels = chan_num + 1;
 	indio_dev->channels = st->chans;
 
 	return 0;

-- 
2.43.0

