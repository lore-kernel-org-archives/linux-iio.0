Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962445;
	b=oe/Vk4J9QyXcLMefTc7ptD+IDADTxCw+tUgy8Z0N44V3sz4fBpOi+7pYEMdaEpc3b7kn
	 9QBXRuxgtGmkRgUYCbkTKodKes7gtNUvYpZqsAcWAhRTf2Ic+ZflwFBnyzPluSR1gQdyC
	 sU5atc9mgvl5Zge7icPvwF8tOTHP7t3F3tAqLykmf62hB4GXvX3nnxKvHF5MfobIqhuRD
	 NjeJ2cIZVpJJVU0nLX3PszcNwEpacaGeil6E/4lFp9Z0PVZSkY7K1Vkkzh0Q8sRri9B4D
	 /fERnfDSh4pAEU0wuaZfWtCVSjnVRCzaEUMGJBt3CjAbTOMGa0PZAPJxnGMzKb2TEYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962445;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PQJ1N0OxM7GVY723Mlk1WVmqJzOmrYbpq+GeGe0koUA=;
	b=kfy3COLKOPYFgBCN56OzbBnW/h3SIibZITBElAOUeHZfsakUzr/2K/tOalDG4wQfGyX7
	 iESWhZD0wMXkodfnQEEozJey8Ytcg9kXN99tTm5AE8Y7B8QWXVsGwvvAfesdpYECP8o/S
	 D0hRID/tyyj9BHrwGtWe+/aj5Y2YeHvP7PQEnTvUc+7bw9v9b7d5tlHp5ElS6WNzo8xRl
	 7pFFnpqO0TNBsakSImtEiN92r5lpQlpsXRkmmCzfnxiVp6q8umNFhJsgW1iW9T8OS+0AZ
	 4Uzcej/GfapdspMA2eZYHYBBeMzO8RKeJcc335Ny/ZVRlTY3u2kGyFTOEMARhCbTXKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cziQ0ttB;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=zumRHM8P;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D2E606A339;
	Tue, 22 Dec 2026 18:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D2E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cziQ0ttB;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=zumRHM8P
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH6l5a2295956;
	Tue, 22 Dec 2026 13:00:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=PQJ1N0OxM7GVY723Mlk1WVmqJzOmrYbpq+GeGe0koUA=; b=cziQ0tt
	BpoboqZbZK4UgH5wpCNGPLm7a2BiqkgGWmh4n7zY0RLXovXy9TFl9pAoN9yGHr6g
	nuDugxzM42KLUsV5ZvEclRPAPzBDfWGdEQyYEQdFTVdbFqTGH18o/Pqk3naUNIvb
	b6RrDuZSK1AAG7VVwZhK3AVBdHEiSiK6la/RmtIhdkIS15N8l+rQxKh0QNYjjHrJ
	u6lp+fL2WqRvQz1uTsKkwnIHKrhxIwqskB6JKNf8wwlVpevDTMATQBmjGAv84n7o
	dHVf0DLqhMp45ao4wXQXfJwlOl5cleEVA6ydwICbraYgSley7zIIl6QCZA5IWHCC
	cxvPaqk+fNllN3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=PQJ1N
	0OxM7GVY723Mlk1WVmqJzOmrYbpq+GeGe0koUA=; b=zumRHM8P1UZKCnlFSJFhz
	yzPBVAukqMoz1y/swZA00bB90eLV/3RXPrYz5OVi9Mvl2V0/b3Y4txNdKtnl+AFt
	LS69SUXd6LEs5B7NnIYRxPId9AS2u6aPKPoWGsH2+2czKLQDBWaEER6bVTAip1UG
	eCTiqem6SftNw2IoK0xVIpSk3oVKL5YWhBTL2InEs6EAFOcs9ao5CJtUNt+wBrYx
	wuhMSOcK8SM+9wEbfyktgmaWfdQdhzhYDpkvZCt13gw7l9tr0+ysWE1po2n/svVS
	p3n9Hcj3H0VnWcHeit1NkWvi2fwqEPxAOrY7ANNuSu3dG2Iqjy2KXt6y5sW6zEph
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmrsjgty-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:00:38 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BMI0bhd060243
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 13:00:37 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 13:00:37 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 13:00:36 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 13:00:36 -0500
Received: from work.maxim-ic.internal ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BMI0LTe019478;
	Tue, 22 Dec 2026 13:00:23 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>,
        Conor Dooley
	<conor.dooley@microchip.com>
Subject: [PATCH v3 2/5] dt-bindings: iio: adc: Add AXI ADA4355 IP CORE
Date: Tue, 22 Dec 2026 15:00:11 -0300
Message-ID: <611174a4f2ceb5bd4713434ec6e32ab272ce6ede.1797961545.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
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
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX3R47T+c2rINF
 OC/iKYePQ3ziNHKhRWqanxZu6zpPUKu9YlcOvcHMwKwj1plOYwyPbSUbSC6WGLyyPukHBtELe7q
 +oUEEtsVNwu/BYwckhfGCxFUoaC3e4yaf9/F47IncHrRfAOpJtw8
X-Proofpoint-ORIG-GUID: RAWZWPHjobUOkJ-3vd3k5xECWe11ioBQ
X-Authority-Analysis: v=2.4 cv=D9zSufRj c=1 sm=1 tr=0 ts=6b2abac6 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=wI1k2SEZAAAA:8 a=XYAwZIGsAAAA:8 a=gAnH3GRIAAAA:8
 a=lleHVQB50WNLa_BNRw8A:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=6HWbV-4b7c7AdzY24d_u:22 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-GUID: RAWZWPHjobUOkJ-3vd3k5xECWe11ioBQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX8IB6rdMYBkqN
 0+tqHk02kS4bBrih6x0vzsQKyd4SL+rqgcC9x63EZDeDo/kW9ov+vHcNmBwT0Oa8fcK15RyMFq2
 EBBIL6Ai3TabxJ5rCzJ9bpVrkmhnSXjVChl1IDQnzO6JyRU5SNy1GkAb+u/Y753LwlyAAGaXyQ3
 o9EjWJ585cKWS4t2B9iHSOZJm+ztm7aMGqLBQkhHzf/IdWAEnVSf7z25LKm6belk7nVKHqliDmZ
 u3YJTlRt7qRVCKF1Z3tHZyltNw2DTgd4VGrNDYjEVa4ei80wMF7UWet6wQa1hTyYIu/2RnfgMoW
 4h0xC/1XZCePyuAJ4jdcms6FqODeJIfP2TkxdAms88mWNaINJm4Mu6tut8iuuhhLcOAbgZd1vxL
 r645i0BgpIhamF3ZXwR+Mpl01Bce4PNxs5lvszzvIeyH8wMMmZ6LgyBXf51Y7ucHuc5vGiBdJPj
 kqx6ll/HtEJNmd/Af8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501
 spamscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

The AXI ADA4355 IP core [1] provides the HDL interface to the ADA4355 and
similar designs. It differs from the generic AXI ADC core by including an
extra register to report data synchronization errors.

Document a compatible string for the AXI ADA4355 IP core.

Link: https://analogdevicesinc.github.io/hdl/library/axi_ada4355/index.html [1]
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
 Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml b/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml
index e91e421a3d6b..fe0f526b0ee2 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml
@@ -38,6 +38,7 @@ properties:
       - adi,axi-ad408x
       - adi,axi-ad7606x
       - adi,axi-ad485x
+      - adi,axi-ada4355
 
   reg:
     maxItems: 1
-- 
2.47.3

