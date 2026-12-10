Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899849;
	b=PWQZKjY7TsdHUyOWlnKTaYzMbn+6GG0bySLpwGYRmOmk3zBuxREisUO2KDG6r6FuGbxN
	 4ME5RkodpXuB+S5oGHxUOhuWKCLU8ZxgafX2xo0wNgvKRJD+SL5SWq/i/QyX1WyQRA1c5
	 1vjoi5B4iUVb9byrR/cclCQRBfLRJNA8Z7Hub7VMfjv5VYhuCESBb4kUnHE8ENp+lRXBL
	 A85qGvA6NSHbrdjQ3RRNL+I7z2EvwfxzM14IAby8gbp8NimchTOYS8eOcb8jvyf2FcaLi
	 Vs0ooa6hGxRvEghq6zfzflF6/Vni+KTRqxu49F3kGGaNQGgKsonmBiKBB9ABz0j4k8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899849;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XzxVnq2COC6yN/GrFbovDo3bfUHjVlpSBMh5UakEgHo=;
	b=te6o0yQu3u9FDnK0ntsDv0a0+7GduE/HWVH/+Lv9PQFf5D7+qkGP+kUGnqalWV0aI+Or
	 Jf9LKDMIos5bsKRcNil/JWd90zOWELANmscXfJ2d1RjqH4M5hsh3DOMIWUqxAM5m2U5uH
	 4mtq4fO7URYYE57ctVXmvK+/kpfq3XLbsuIEiwHTxIsyCcZMAgP+3l7oWtEOI2qQ7BsKB
	 /U+Lb1M31/+gudYOF8HB/3DB3q6Ke+GLs0C3dgz45ijJ+LCfZq8gK4PNfgmZLHziUJrYi
	 t9oDPjft3ewUOifOYxW9R+dkvPPpkOm/h2dbL0u31R9KszdKs3sI6jiRUHgPRjnIQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PBg2wIW1;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=v4CN4Jr0;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54390606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 10:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54390606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PBg2wIW1;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=v4CN4Jr0
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA86Bn61973830;
	Thu, 10 Dec 2026 05:50:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=XzxVnq2COC6yN/GrFbovDo3bfUHjVlpSBMh5UakEgHo=; b=PBg2wIW
	1jg5nDS4oGWK3uS3pf2wv2E8Xek9dltd16R1Kh9Na8zNwI6zxhnPQOMgQQN7rYHQ
	g6c/n0BGFwYxGOD4PQKgQXJrCnRfEyZbVbSB2GzpemadCvn5IorMTTeNJ/6HFpEY
	I2dveXTlbgXR4XaZy3qKahXUXs7ZTv+Posz5ikYlCR2+3GP+OKF4tcnwvn22XmFY
	8DKWre+OiU0/OsOOsfO6FUBqWAJJAAKt2NnwfpxbQIqsNExQ8JNui37Nl2vre7Ln
	crRdYylSmdEsLZTUPS0QguAvhcowVEz76cFbVXDQpyNHArWqDjGxPUlGrGYuiAPi
	sYRMAAVE9ZRTEIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=XzxVn
	q2COC6yN/GrFbovDo3bfUHjVlpSBMh5UakEgHo=; b=v4CN4Jr0hdsvGx1BYmMq2
	/48CXZYs7QZu2/ZoZKEAKicQWwW+o4oQXXeOrckSGFPCgph+KRPsGawjxsE4x/Tv
	WqwXDnWTN24qVocHO80HZ9hiE4GG8lnXZmYBUtgw4XbBXBzTyun0cAnwP4yrbapT
	gZWd9xASUGWcn/oiTAXwA/RJ2k50GZD5I9EfzhooEIcjZL1JzRVEOwurYwikH+Fl
	1l10FetbFvvcnlnRJk3khO6GvnQzD4Hl7vm0vu+9JfmAw1qjGv/D0iBLjtMjdKYT
	w77OU8G5MWGaFGJaidgXD2OKSOd0EOFCRVVahtzB0Fd9S9/6m0IZuBnRbKEhx3Ep
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev4798eb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:50:46 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BAAoi62046907
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 05:50:45 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 05:50:44 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 05:50:44 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAAoTi8013702;
	Thu, 10 Dec 2026 05:50:40 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>, <linux-iio@vger.kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>,
        <Michael.Hennerich@analog.com>, <andy@kernel.org>,
        <joshua.crofts1@gmail.com>
Subject: [PATCH v2 2/2] iio: temperature: max30210: use guard() in buffer_predisable()
Date: Thu, 10 Dec 2026 18:50:21 +0800
Message-ID: <20261210105021.426-2-johnerasmusmari.geronimo@analog.com>
X-Mailer: git-send-email 2.44.0.windows.1
In-Reply-To: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
References: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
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
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1a8406 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=N--XFCr6TIEc_64PeIT2:22 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8
 a=G_hN_4WkrHG6cwDddrkA:9
X-Proofpoint-GUID: 7uwqQMyvLQZMkgfxW8apivScrbownDP_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXyJo1f/vUrTNV
 vu1V91sCJWS6KiVVZhC9h7wR1k3QpMlYE/Ohyp0a4TV3RpDezcNSUeev3UU0vQymxD/jAn8nk8d
 u1ne3k5thlU/7YFMoTLYxNt6/k32Xw0BEy4mmWFP5fCoBfN4pns9rFgYdSpkCw/Nun3icfmp7sF
 bye9sbXv+poxHuGqXFTLs3928iJd+XGmTF2LgqD6DLML8RXywDK1FQ29WhOwBbNUpwwcpdLqCsT
 SuRZBdvqXOYLf95RroVuuiWWk6fJmhpAkzFEWz7COix9oND4x6R9QMe7cHeKngHjWOE5E0knevH
 /VcLmfaM7V01xijCq2ZWC399JD9v5LFno6BMtbClUIA/IkLkOhsmqfw/5EE/9SO6ZgE86Ar2a0R
 ySwJqM3Rg8Oe92M42OZn9KlBYUK1nfqrjKiumjWP8y9XrG1qlCDy9V2P78Rx509xlMsvmklMlep
 ZjFC3tilTJVTRXhVJIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/FT2cNxogq2h
 P5r9IfVX8lmCKDGZsFc1Txx8mWjywfkCsFTlDbMP5kBvQRwxmUBg6OPU/a4wIadmD3gcwv5kz2Z
 qZbqsO6CLNbB+PLWtvwqt1VbO7zQmsGY08tVsnpAntIXXOsv0xOO
X-Proofpoint-ORIG-GUID: 7uwqQMyvLQZMkgfxW8apivScrbownDP_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The mutex is held until the end of the function, so there is no need
for the scoped variant. Use guard() as suggested in the review of the
original series.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
---
Changes in v2:
- Blank line after guard() (Andy).
- Explain why: this was suggested in the review of the original series.
 drivers/iio/temperature/max30210.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/max30210.c
index aa4b8ecc1e980..894ecadda74da 100644
--- a/drivers/iio/temperature/max30210.c
+++ b/drivers/iio/temperature/max30210.c
@@ -659,8 +659,9 @@ static int max30210_buffer_predisable(struct iio_dev *indio_dev)
 				MAX30210_STATUS_A_FULL_MASK);
 	synchronize_irq(st->irq);
 
-	scoped_guard(mutex, &st->lock)
-		err = max30210_autoconv_put(st);
+	guard(mutex)(&st->lock);
+
+	err = max30210_autoconv_put(st);
 
 	return ret ?: err;
 }
-- 
2.34.1

