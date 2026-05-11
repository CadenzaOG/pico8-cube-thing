
--matrix

function _init()



	angle=0
	
	c=64
	l=64
	

	projection={
		{1,0,0},
		{0,1,0}
		}
	
	
	roty={}
	
	rotz={}
	
	square={
	{{-0.5},{0.5},{0}},
	{{-0.5},{-0.5},{0}},
	{{0.5},{-0.5},{0}},
	{{0.5},{0.5},{0}}
	}
	
	
	points={
	{{-0.5},{0.5},{-0.5}},
	{{-0.5},{-0.5},{-0.5}},
	{{0.5},{-0.5},{-0.5}},
	{{0.5},{0.5},{-0.5}},
	{{-0.5},{0.5},{0.5}},
	{{-0.5},{-0.5},{0.5}},
	{{0.5},{-0.5},{0.5}},
	{{0.5},{0.5},{0.5}}
	}
	
edges={}

for i=1,#points do
	for j=1,#points do
		if is_edge(points[i],points[j]) then
			add(edges,{i,j})
		end
	end
end

end

function _update60() 


	
	rotx={
	{1,0,0},
	{0,cos(angle),-sin(angle)},
	{0,sin(angle),cos(angle)}
	}
	
	roty={
	{cos(angle),0,-sin(angle)},
	{0,1,0},
	{sin(angle),0,cos(angle)}
	}
	
	rotz={
	{cos(angle),-sin(angle),0},
	{sin(angle),cos(angle),0},
	{0,0,1}
	}
	
end

function _draw()
cls()

p2d={}

projected={}
index=1

for p in all(points) do

 rotated=matmul(roty,p)
 rotated=matmul(rotx,rotated)
 rotated=matmul(rotz,rotated)
 
 p2d=matmul(projection,rotated)

 x=c+p2d[1][1]*l
 y=c+p2d[2][1]*l
 
 pv={x=x,y=y}
 
 projected[index]=pv
 
 for v in all(projected) do
 	 circfill(
 	pv.x,
		pv.y,
 	3,
 	11
 	)	
 end
 
 index=index+1
 
 l=(sin(t()/8)+1)*14+32
 
end



for e in all(edges) do
	a=projected[e[1]]
	b=projected[e[2]]
	line(a.x,a.y,b.x,b.y,11)
end

angle+=(0.5/360)%1
angle=angle%1

end

function matmul(a,b)

colsa=#a[1]
rowsa=#a
colsb=#b[1]
rowsb=#b

if colsa ~= rowsb then
	return nil
end

result={}

	for i=1,rowsa do
	
			result[i]={}
	
		for j=1,colsb do
			sum=0
			for k=1,rowsb do
				sum+=a[i][k] * b[k][j]
			end
			result[i][j]=sum	
		end
	end

return result

end

function connect(i,j,o)

a = o[i]
b = o[j]

line(a.x,a.y,b.x,b.y,11)
end

function is_edge(a,b)
	d = 0

	d += abs(a[1][1]-b[1][1])
	d += abs(a[2][1]-b[2][1])
	d += abs(a[3][1]-b[3][1])

	return d == 1
end




