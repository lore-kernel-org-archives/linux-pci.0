Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862333;
	b=WA2csNqJ8RCKj0PluI4jrDFKyByLhMFGxaBI4XktmV1J9mSmVLskeDa8/YN/6WW11eYt
	 AavaLDmSAK4uuhuAFONnxIm8PRzesdgtklQBNM/t/b1cDQvaBD5kwFDQDYriTnoL8vEUF
	 lSQ6QBCWBhzFcO5oECzme6oldGmIoj75yx28DJfnfofq74tWY5p2suupd2U/YrKnHCZvW
	 Kb7XpjejGHVf1sU1v5lZ+av1KfCuZVS70jUKKnn8NlhYds04u+ULjQZS/4zCLZ6ebAXhm
	 1T5/4TNUu5ieZ1dDjN4y/hbXQHLr+VQto/Gb07HlwmkIdEeRQOU/Ho+/C2W3Am5GKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dHCm3M+eyFb8RkziDUVc4i+odOmhfq8SpvFx8LB5/yg=;
	b=jG+aMH0AAhztCDpLxgfqeL1jOhSim8i9Ov/OV+XtAy0psTQ1SrUg+1dVeYVp9U4BxFvd
	 8u7POEidmJl01bUnbJK4sbyJ0EvVx5dPw05uSqeUzWih/cMuyp1hYS5t+TmKUBT7BLFol
	 Jt/COH1EaXyEpRJ7zweW4Djl0/FiDT03q8eKxfT8r8tlh57vq75yAQdqZ1bwNDZkXEKeu
	 QNzHnUTHfskUi2vqPaq1DufD+yK8GLmU/GS66BgDq3Bguzsh8XqlJFBREM49ModLMFuHj
	 zybp8HmQ0Cs3ijpVQrPcJazAK8R4I21dpCkr5A1VKaNCBQjs19+SuvcjtUX9CvxhaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPiNQvIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4DE606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 14:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPiNQvIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18031F000D9;
	Mon, 21 Dec 2026 14:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862332;
	bh=dHCm3M+eyFb8RkziDUVc4i+odOmhfq8SpvFx8LB5/yg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fPiNQvIxoCVJ6TQHr+0d/rS1lATfYO69EfPaaAWy6WodHVjJQz/NK4FjCInPE50DS
	 peD/AeeSeBF4csLCRCyESqq3TA8uPdRPe0NErQ+DgC8dnjBSUgk9xMQvCTnw4yZxHB
	 rBSO9sX4hfHeK4M6fc2Ojk0g2hkHHeK74XvHv6Jy/2UQtzEd5Y8lEM6j1kc7VYi0L3
	 Kloeq2ijmH3YaLASTlMOZdDDrIQLIWdsL6kv7VdW7eA80/fPSkrFGDkTfXcgy5BE/r
	 Zh/9lRDrjIU9wIZNL3q5JbrP1Aw1QZRWvQp5SjOBdQ3iFBVTPuX5L/HgPAoDM91qqR
	 R6kaY1K7zva7w==
Date: Mon, 21 Dec 2026 19:42:06 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hans Zhang <18255117159@163.com>
Cc: bhelgaas@google.com, westeri@kernel.org, linux-pci@vger.kernel.org, 
	Yunlong Li <lyl_131215@163.com>
Subject: Re: [PATCH] PCI/PTM: Fix context update write buffer size
Message-ID: <aykzYG0Mowfvmj1z@debian>
References: <20261218015102.3331856-1-18255117159@163.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218015102.3331856-1-18255117159@163.com>

On Fri, Dec 18, 2026 at 09:51:02AM +0800, Hans Zhang wrote:
> context_update_write() uses a 7-byte buffer to read the PTM context
> update mode.  Writing "manual\n" via "echo manual > context_update" is
> 7 bytes including the newline, so count >= sizeof(buf) (7 >= 7) rejects
> it.  The "auto" mode ("auto\n", 5 bytes) is accepted, and the read path
> prints "manual\n", so manual mode is inconsistent.
> 
> Increase the buffer to 8 bytes so the 7-byte "manual\n" input fits with
> room for the terminating NUL written by buf[count] = '\0'.
> 
> Fixes: 132833405e61 ("PCI: Add debugfs support for exposing PTM context")
> Co-developed-by: Yunlong Li <lyl_131215@163.com>
> Signed-off-by: Yunlong Li <lyl_131215@163.com>
> Signed-off-by: Hans Zhang <18255117159@163.com>

Yikes! Thanks for the fix.

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
