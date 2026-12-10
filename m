Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918199;
	b=JKk2LevaP/cQJlgAgTNcrqoZyOK62iH6z7QthjoC6LmR8KReUBRI2RVPlA10Cs5r7YfI
	 1tugprAEwpcu2yhGsl+9EI9W7/gkn5HWmeki97Zwz31ZSmTkOwBo8sRT2e0lQ6yqCaJhh
	 dWls7n/BUIhaAcjAmrmYzgHJYcbg23PuAOZFS8u3NWH2DZTQczvo5CJiiidHEjPtOcQPV
	 IA6LIMuWpDk5b54gFVEnSz3Ka+Vj9WPvLicwDHkYRE7cNGlq4Z/shBUyw1L/O/5MJuYI7
	 DYBtjiwQHC+Z3wWI2sL6hZEwSUgkuWxp7vnnVgVOQRQaBtAXUGEW7LnZ7LFzi/L+5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918199;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UJ8BD3S+MgW9X2p1Gnjdh5hFmQVEFg2LvlGcHSFDJEk=;
	b=HoCWAYVnYrC7n8htz4H0eIrVEmybimRHdRRSVBOeIvyXgKlHjJQw7BSsf60YSrjm2KGM
	 kQis5WoDTngizWWRzrsZXF64gLNcyEjhN7A4UGNWccEVpk0/wLmP8S3uh51hzANbMGzSc
	 BmAHmRBotVkeSs32UlOALraF+aCQPHoj7Lh9ym2JEuK8cR4jIhSVHCejx7k931qnrELTX
	 A4Rw6Z4N2nounrqFd7S2pJXoBwatrDsj+pvGjEKD5/tlIAGqmC1lh7lTtBo6qwVr2iTKz
	 DUZDDwYlVMUpbLXi+kCmYyyYNm9u5O0cu0WmLtFyWo33eVJEHHFdVZcO3tEelwjbS/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iEu26FL9;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=L79f0rIn;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C1D606A338;
	Thu, 10 Dec 2026 15:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C1D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iEu26FL9;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=L79f0rIn
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE2fia2113318;
	Thu, 10 Dec 2026 10:56:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=UJ8BD3S+MgW9X2p1Gnjdh5hFmQVEFg2LvlGcHSFDJEk=; b=iEu26FL
	9RvdtzpTXwOzor7N2s/Wdr3wyw4HLctGKU2c81NOKz/mOl5sup097fCkByK/C2+s
	PKMFBNpT8RtfP7hjc8ZiKW+6vCw7fxUyPGW0EdW/xE9u2Xcj/qDV8LVaua7mUt+E
	WzrP1rldBDXeKFE2vgkhXphKHSweT2UNJRN58WQ2SlYItEPLx0TzjXjUD2ZSZsJP
	fhta13zEUdNigoYHILgpT0+gnVH0VmFRhV032JFRsGZqDp+K9LTS1VLiIaMTNy9C
	ogo1DO+nmSPkhb8h1F3k4mjh1HRwahaPZRbh1OEMAFfUYa4sMgPhP+GWZj4n4RFI
	1o2dZdyWgQgkHug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=UJ8BD
	3S+MgW9X2p1Gnjdh5hFmQVEFg2LvlGcHSFDJEk=; b=L79f0rInBxd1C4Rv/HbkJ
	jKUaXTIg54v+fkXhiL57upQsT5vZeQFz+683bex/p1/zQA5LVSxSkVqwi6SAL7zu
	tZKdYVQivhFuzDMOzyz+tKeOOi2nDqsgjMgbwIKyu7Mg8RulvcoQew3socS8n1NX
	gegsDm0qd6Gs+YDc1L6Zcs4Wqieb20rpmV8Z6LPHUBLKhew7taTHoAAYsz1cfnYP
	TGSBa+6AcfzklC2ntrP93I/GTnT6sUr+Ipu3nP1OdP6HpzdHgTRu2/xe6jj2oN2L
	lp5Bi1lK2aMu/qbxaOyM/bl+bEe9Va+HvnqjIGOVJd8KcEq5GkJzZwQujv0q2kvz
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6kej7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:56:35 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFuYrs062042
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:56:34 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:56:33 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:56:33 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFuKGb014100;
	Thu, 10 Dec 2026 10:56:23 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:27 +0100
Subject: [PATCH v2 15/18] iio: adc: ad4170-4: Fix channel count with 15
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
Message-ID: <20261210-ad419x-release-v2-15-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=2170;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=eF2bi3JEYaojf9jYtsTO4gNkISTKKdH8JWV23GAqBU4=;
 b=6znGjKTrDcoBUZrsw4VuezI5yD0J1Rlzr+Tgsm64j6Z/Y+MGj+Y07QXgmgZod5St2IvjupRPt
 mroCD6+wuCUAWzL+pV4I0gnZU5TrToZW0rl1W/as9b3X8VDyzW1R6I/
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXxbut9mD0pyRA
 SOwyz1NX+jeTed1CZgjefA17eGuEgtBXyah/F5t5Hp4ldxFVX4Omtsv1YOK1EaTugedBD9yAHdF
 hEav3P7kSgdUnZj4FSlJlubyI1jYp0xlQP4Tt1YGpVg7WY+wmHB3aoaKi6hODwmAq9KxQDuhrCn
 fYuLfHWQuTixIzmvdgRlrO0bifqwOdy/Q9a6ymqo/CTzyzf6y+B8N8X/aj0lDpVy7X3UbvAkNjy
 UycgLBhxDs5GrXk/dE7FKqyYDxczoAE7yHJul8GvLiTBTiGHyGAB3wqCxukffTyD6qk0CL2jMPK
 Y5D3dNfLDnlMFC7IUT0mDCgSuihtl0o7hOIsrAMdcYfP5lntrSRajDZz86F+p0neLOsGtssPI2q
 Iez69JBqQ5679BJofpiKl3n1QnytSsAziOiP5RsYvJ6LK389uthcQNX+t3urvdOXDTh7cPpJScD
 ZL9UMBjey4tdccNfeUg==
X-Proofpoint-ORIG-GUID: jCh1oj4c5mPfHrUGeqs44avEy1tPGxE5
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b1acbb3 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=x1__GVx5WxJTVGQS6gUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/nB1pNuZfnxd
 9nLerEkmx1G9EJMd3HgB2XVrszuHwtwV+MQYNAvnzKahWM6IvHZjJDMTgu67kp+ExCENH9wB6hF
 HYmZ0SD5yCPEMDucp59CKXIgsMP+3MdXfYhyKHs7IK9vAOSLfEEY
X-Proofpoint-GUID: jCh1oj4c5mPfHrUGeqs44avEy1tPGxE5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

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

