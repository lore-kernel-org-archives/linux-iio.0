Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135385;
	b=2olgw1ECStS1oD01PMKBE3CvTPk+O9g8OS68MB+ZwHSlpS/IuJgd4f5RYSiz+Fco7nUK
	 pfACS9lgN2G8gO7o8GBb+da4XmmzXPpmKdo5aLT8DROL/2k6zAPUx70MOUCt1YSL7j9OT
	 +ymwAKwkzw7CRtxVA14Aqec6DXdpRqO5YiSnpaz7Q4vCmqhiRj0JNSbJO35v6o3a/xboI
	 xXYUv442bwwewEZZGsQPQqmewLRh2cpswOFHLKTulZApeCCUe9Ch8OQK8lnHvSWfEbiQe
	 hCqK1lTBDQp5pY77Y+hw1Mm7JFeUN6mfusEmv1bLppwkQwSglsp5LtV/QDrknRNre5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dqCZnmfKIOPBGiNvXi48QT3GXNhKQT0SrUWVc1gXK54=;
	b=YvtZ0gQVmpZCJ1Jkyai9d4H+N+O34FCXB7d8GegttP4RMSCiT+F50FtNmzX9eaAjV1A1
	 OpTDWT9Bm0YyARByehFy5a/3RURhMjqK/+GDwYP56ua+L9DqzsCyfQCv96wY0aAYkPKZs
	 kHswbiBVoKkLaWVWwJQCjnwALx0lYi2/7sbdSTk6hYFaMxf4ROEgUA8Yhc19jIkP3W+8i
	 R9ixTgduvLXZ3TDEXhowvPkClxiXX4qpfbkQDgZkN005A4oGmDhwzwgu9trfR4zF0mQms
	 hhz0rcpfbht5u0iG5/FINfwc35BKWmSwe1NlkElUdrZD64dAFYu2Vt6JequV6smPtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEgE2Sh2;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301FD606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 04:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEgE2Sh2
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso1774732eec.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 20:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797135384; x=1797740184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqCZnmfKIOPBGiNvXi48QT3GXNhKQT0SrUWVc1gXK54=;
        b=oEgE2Sh2J/XWsSk4q6CthMf0IJENH8zHwpmLFvjUPQyw0WipFaUtMl5CkJ2cK8kHhj
         69PjC4BItZ43XX7SFe7r6Xb5EPzSfmbQrO29gclRaJ3VgnW9r9FraGK1MRGvtct1eyLy
         7nIfxMPqmNn3EqsyulZuVK9QLu3HWcwpVCOKwh7e0JAHt83XMVK70gK+8nbAMkW71uPW
         trew1ykerh3tMYR5as98odTy1Jrh2M7drAQU5X+KXrA5kp853sog8c4ZWOptPV+h+twk
         /xpAbJ0/9uOu1bIYcLUVTqqBhsxxaMY8uJoJK+pIvePK7xUHxn3Iz/rJSY2QPgfpN3pI
         XI0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135384; x=1797740184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqCZnmfKIOPBGiNvXi48QT3GXNhKQT0SrUWVc1gXK54=;
        b=yZ3HD+OQKl6+DZv7Rllmfsw2hAS2T4mEqqc6A0MZ+q70tZyCPqOBSbDFFdOntK/92e
         OcQp2hmlUXAqqWo1XRejAJNY/WXMd5Itpq61/7DkOPjib/vrKaeL7rb13fC5spdUEkJp
         xa6b6H/1Je0C0yetAsM0cDrw6UtDNDHeZ20tpGuTiPyi0hcO+6rpkfTj8XwRlWl+f9/l
         NMojb1vhdlsrSxmUZpLF+N0jrGV5BUIVuvQpJeVgFR5aKUpC0lrg6waSmPEucuVkI/9b
         Z8hRc8c0hTLPl+ri2J+fKg1GK1PgsRUbVeFd0zzBUQa6C7KiK5QRFshdDvh4ZmycWIU3
         NXXA==
X-Gm-Message-State: AB4q+uF8tP/KmpRJ3DbH6kAgBdg7c3n46HrbE79hHQrY92HDZQLNiP9n
	thKhs7pys15UN5F2jMkr5dgs9j9jdEEYNG6YixVl0JeWmF4CXOmLbvsjarJ+pYScb0s=
X-Gm-Gg: AZFdTZetKgz2yZHgfzLyHkzZqaHmEaUiPQlp+yDHDPblmK1nJEe3ReLyR+wRbjzkzSi
	yDqmZYoPwS6KtciCldM/9biNRkDrGnARQ7so6GnRfKqr81jXeUmDXnPd53NYC8iKkkku/cxFbKG
	vY+/aJ0IvI7Icakm2cOdyympohKiZZwqiTxuA1EysSwx0vRygoBbkwgpxvUzJwsKI4kTA/iTCvV
	In9SSKMfSTnfwoj+tq8tlb00ovSmGCmHdyFeMcx+5ODWbSXlSyB8VmoOKvmmI8ga5+3IPA0+DBP
	r9/Wcqmgc8KkHPC+tBZmuHhmPpGb5dpDvPuf0JXEkEUwXsYSjLZwCTXR70X13xvVi6ftMlV92Ew
	e9o+32hjLOxekfUWpuWplFHGi22DGOFNYlOK1F3qtAKeEfI3icwAV6hxumkORPvE+xC/dhq5SYC
	QwJYPN/jGJyQOqwv/h153Hy7sbFlkSZbvmqLvMftSp0AK3vfdogZJ1q8d/lEq8ZDJsPQhGMKU1d
	LOpZYwUZ1XYtg8czT0lveLX8bmhHQyMc0e1vEIXkUb6HgVLCID6FBzBL0FZzeIrwP4a4tHXFSIT
	l9EpdagK4temXqWkLNxSuMyZ1V7w9rqAy6I5hsnjGwXC/7H6g64XFJCKwGHqoc/qngrLTWDozKP
	4RzKf/x3888bRs/Z2BfGXUn9JymDkH1t1BdI9ywzYeQCdbO6vYQ==
X-Received: by 2002:a05:7301:2a02:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389f4ad3087mr4289447eec.2.1797135384307;
        Sat, 12 Dec 2026 20:16:24 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.76.86.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm13445065eec.20.2026.12.12.20.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 20:16:23 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: peda@lysator.liu.se,
	jic23@kernel.org
Cc: linux-iio@vger.kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	liambeguin@gmail.com
Subject: [PATCH v4 2/2] iio: test: rescale: Cover negative scales and invalid sign pairs
Date: Sun, 13 Dec 2026 13:15:57 +0900
Message-ID: <20261213041557.180-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261213041557.180-1-carsonwhite060@gmail.com>
References: <20261213041557.180-1-carsonwhite060@gmail.com>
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

Exercise the offset calculation with a source scale of -1.5 in both
micro and nano units. Check -0.5 separately to cover a negative
fraction with a zero integer part.

Use a separate KUnit test for a positive integer part paired with
a negative fraction. Expect -EINVAL in both formats.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Changes in v4:
- Restore tabs and unwrapped diff headers lost in transit in v3.
- Use git send-email so the second patch follows the first.
  There are no code or test changes since v3.

Changes in v3:
- Move the offset tests to their own patch.
- Keep both -1.5 cases and the -0.5 case. Test the invalid sign
  combination separately for both precisions.

In QEMU on x86_64 and i386, applying only this test patch to the
base kernel gives -11 for both -1.5 cases and accepts the invalid
inputs. With the fix, all 62 iio-rescale KUnit cases pass.

Coevon helped trace the offset path. Codex assisted with the test
cases, verification and patch description.

v3: https://lore.kernel.org/r/CAMrKeeFnHX7W+qP4YL7C7Nc0Q_uD7sqX1hE6kUWYJyVQ9zgS_w@mail.gmail.com
v2: https://lore.kernel.org/r/CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com

 drivers/iio/test/iio-test-rescale.c | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/iio/test/iio-test-rescale.c b/drivers/iio/test/iio-test-rescale.c
index de4a09f432c0..9e4a24359b8e 100644
--- a/drivers/iio/test/iio-test-rescale.c
+++ b/drivers/iio/test/iio-test-rescale.c
@@ -571,6 +571,33 @@ static const struct rescale_tc_data offset_cases[] = {
 		.schan_off = 14,
 		.expected_off = "-78", /* -78.50185091745313 */
 	},
+	{
+		.name = "IIO_VAL_INT_PLUS_MICRO, scale = -1.5",
+		.offset = 6,
+		.schan_scale_type = IIO_VAL_INT_PLUS_MICRO,
+		.schan_val = -1,
+		.schan_val2 = 500000,
+		.schan_off = 1,
+		.expected_off = "-3",
+	},
+	{
+		.name = "IIO_VAL_INT_PLUS_NANO, scale = -1.5",
+		.offset = 6,
+		.schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+		.schan_val = -1,
+		.schan_val2 = 500000000,
+		.schan_off = 1,
+		.expected_off = "-3",
+	},
+	{
+		.name = "IIO_VAL_INT_PLUS_NANO, scale = -0.5",
+		.offset = 6,
+		.schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+		.schan_val = 0,
+		.schan_val2 = -500000000,
+		.schan_off = 1,
+		.expected_off = "-11",
+	},
 };
 
 static void case_to_desc(const struct rescale_tc_data *t, char *desc)
@@ -701,9 +728,25 @@ static void iio_rescale_test_offset(struct kunit *test)
 	KUNIT_EXPECT_STREQ(test, strim(buff_off), t->expected_off);
 }
 
+static void iio_rescale_test_invalid_scale_sign(struct kunit *test)
+{
+	struct rescale rescale = { .offset = 6 };
+	int val, val2;
+	int ret;
+
+	ret = rescale_process_offset(&rescale, IIO_VAL_INT_PLUS_MICRO,
+				     1, -500000, 1, &val, &val2);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+
+	ret = rescale_process_offset(&rescale, IIO_VAL_INT_PLUS_NANO,
+				     1, -500000000, 1, &val, &val2);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+}
+
 static struct kunit_case iio_rescale_test_cases[] = {
 	KUNIT_CASE_PARAM(iio_rescale_test_scale, iio_rescale_scale_gen_params),
 	KUNIT_CASE_PARAM(iio_rescale_test_offset, iio_rescale_offset_gen_params),
+	KUNIT_CASE(iio_rescale_test_invalid_scale_sign),
 	{ }
 };
 
