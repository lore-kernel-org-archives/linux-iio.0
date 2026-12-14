Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230645;
	b=l1Q/lRAYBfZ3m/srdB1vFpWWdZPJ7gmt4wwFPjSdd7zD6iiFX6asn3DlDGDL3CKhv2AI
	 NioLqkB88LmIBcSuZZdxFBMISwhN0O5dgG8eZW6mJgZgmHq7sOTf0IHiCyFRbGDsE/Jf+
	 Fn2kANEm2QnKjbQazU0Xliz1gvNw4U3IP/9HdEeL2e0IeCaOHHwcbbpVudonsoChZTe4N
	 s3Avd3m2QsHelrpq3UV4AFppuzbxbgCsjYVLJflRRwOYFzNwsrhe6bnEjzNi+Icm4Mnpq
	 AT+aTZDBwY0YZBrpz9cvmv7hsrAxU7cIMmvI3Uqes+RFX/wNaIGoTUipAozFF9NOXxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230645;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KWffZhVCdSCnUjcMXKsgSpW9a2QuiFk+kj0qspezvTQ=;
	b=1Ze0lxr5b9i86Izo/3NSzszZEfVm9ddNYq+3sx34Tx+6NeL2IZQnpsQM/ln6ZmeVlPt7
	 nuDxQtXdbtKDlX8jPgs9TJWrWkqOmQA3nLv8+6LK2hzWy92GpajtWOEcrcC/+f4RexuaV
	 rS8gwiXpvWq8yv3rec19oPqZWbNdKB3mBh0hg8vlYInuPvbHf42DfrcaA/gXY3ESyxErn
	 87xb8IiFWsJZxgySdD33mstU+U07Lohz7/uVsOhDmqcvgCMxPPRoY6mYq2bL0i25+iHPI
	 1ZxEXKEcvIPE3aiF/XSoQaKtuTtaxHi2J1saKmkD77ZWp/wf0KSveBNxmP0Qx6LNSpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVdDtMj5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875DA606A681
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVdDtMj5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230645;
	b=Gbh7G2r598q/Sgo54HqGJUqcn6xoxWleDo9zMAZSI/9zvklacGVvx46so2eJdvgaVRTT
	 umry6zoVY/VtyxWQd7hHApDWyxJqGEvIeSwb2ZudmRrlLj3X7xl1ApTba6XZLDuHDcvb5
	 8xcqWZeqrfWKh/tw4oVfyTX6T1x7WpkhvPmaDZhozNncGnhYGUtnm4Z0Qz5I39Wcv+KT/
	 e7I5lE6JrIKIwlNkhrgUi07LyVco/l7OGEz6wg0JaPPRsvvFJSgU/xRXv36y6k8PdbRF4
	 b8MOarc79OAoYSF7gZpmV33/aoUQvqafG4iJJDCyIRYVfWm9jqvxozZuay69hESCsbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KWffZhVCdSCnUjcMXKsgSpW9a2QuiFk+kj0qspezvTQ=;
	b=S6wH3VXJuTB7sT6lqP/ZgbhCrrr56AfhmyyHK/RKJC3zIOYaKQBqYyBmU8vpl1Hcqr63
	 0C8puFBjl06hIHjZWavmuRf0Sq6tp6ADsZ3pATnKJQ+0HR/MYgeId2A0gLk9axoC+0kyX
	 WEhCjzA6wJdUTv4NZ037e4tr4kSe70qgpBmnTvn1nm+p5b9xF/Npa6LzBBRnC3PlfsQm4
	 RRNhSfYj82+cDW8vGhEXerkf9mHsh+m8kHlHLDkMP1QqJjyvtuzuCEqXvlahGvnqXwtGe
	 mFdZncDCsdBGWjlQAa04AX3qpwCg7MTVj215Tu1l+0JzaQ4WQbmne/Fl7m0+XFaIXqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD2BB1F01564;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230645;
	bh=KWffZhVCdSCnUjcMXKsgSpW9a2QuiFk+kj0qspezvTQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TVdDtMj5HdbxybpjUP75CAZ7O5ff1Q7ofROEuqBpdun4WZ9zraKwUltzBY3qJRI0J
	 hCNjuddeOXTjH3E37Bw/m53T/jrh+zJOkSbxLusQim5kEJCdjCS0BljlZJ7SKImRai
	 9BQfzwFmZRDPdgXou4hDXUuoEjZyl3B6gIBSnPSdXdV3/u0d7vTmVgawaG0KMRLOcI
	 P3r0EVGVGZ29NfnFVJeHvezbmzRQw8w4fekG/YXp5da7gWW7AoyHH7Kp5lVZRdQ1Xu
	 ylrkpSryxWn5LldWXNERyAuHEZ3SEF4ayJVIq9PJ5Lgn+kC5348f6LvYLiZpGz5dXV
	 SUcvXRbD+rp4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F1FB53A01;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:06 +0800
Subject: [PATCH 6/8] iio: imu: adis16475: check FILT_CTRL in
 adis16475_get_filter()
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
Message-Id: <20261214-iio-register-value-checks-v1-6-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
In-Reply-To: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Jagath Jog J <jagathjog1996@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1527;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=LB41G/k1kBjwMdSXPDc0EpLzhA0y62l9Hs/cu/YSJMk=;
 b=EqhpR6gaY0PbcKe/cnEg/V2r0OG0U2ASAZBEc/hwbqyImInxz6WvWqiDOtkhuHI+v9+BChozo
 q5QFM8YMP0iD76RspTVeLbaeegBbja+QNk9W4oaYc9j3dCpnkKc0f/R
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

adis16475_get_filter() reads FILT_CTRL and uses its 3-bit filter size
code as an index into adis16475_3db_freqs[] without a check. The table
has seven entries, so code 7 reads past its end. The driver only writes
codes 0 to 6 in adis16475_set_filter(). The data sheets of ADIS16500,
ADIS16505 and ADIS16507 give the same range.

Extract the code with FIELD_GET(), check it against the table size and
return -ERANGE.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan and UBSan. Not tested on
hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/imu/adis16475.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/adis16475.c b/drivers/iio/imu/adis16475.c
index 44520d9216a2..75214e4ce911 100644
--- a/drivers/iio/imu/adis16475.c
+++ b/drivers/iio/imu/adis16475.c
@@ -417,13 +417,16 @@ static int adis16475_get_filter(struct adis16475 *st, u32 *filter)
 {
 	u16 filter_sz;
 	int ret;
-	const int mask = ADIS16475_FILT_CTRL_MASK;
 
 	ret = adis_read_reg_16(&st->adis, ADIS16475_REG_FILT_CTRL, &filter_sz);
 	if (ret)
 		return ret;
 
-	*filter = adis16475_3db_freqs[filter_sz & mask];
+	filter_sz = FIELD_GET(ADIS16475_FILT_CTRL_MASK, filter_sz);
+	if (filter_sz >= ARRAY_SIZE(adis16475_3db_freqs))
+		return -ERANGE;
+
+	*filter = adis16475_3db_freqs[filter_sz];
 
 	return 0;
 }

-- 
2.34.1


